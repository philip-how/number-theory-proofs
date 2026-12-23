# Joint tame and wild digit normality at genuine factorial prime-power owners

*AI-assisted unconditional partial result, 23 December 2026. No priority claim.* For density-one factorial rows, every actual exterior square owner throughout a specified growing height range has a typical, large **canonical** Fermat-quotient carry. The theorem also controls higher logarithmic lift digits and the usual discrete-logarithm digit together. It uses a high-moment application of the classical multiplicative large sieve at small prime arguments, then a largest-prime-factor decomposition. It distinguishes carry profiles of real divisibility witnesses, but does not show that the witnesses with typical carries are absent.

Fix a nonzero integer shift \(c\). Let \(X\to\infty\), let \(A=A_X\ge1\), \(E=E_X\ge2\) be an integer maximum lift depth (only \(E\) need be integer), and put \(K=EA\), \(P=(4X)^A\). Consider candidate primes \(X<p\le P\), and physical rows \(X\le n\le2X,\ n<p\). Let \(R=R_X\ge2\) be a bound on the number of digit intervals in the boxes tested, and assume
\[
                    RK\log\log X=o(\log X).
 \tag{1}
\]
For each prime \(p\) choose any primitive root \(g_p\) modulo \(p\). For a \(p\)-unit integer \(u\), let
\[
 T_p(u)=[\log_{g_p}(u\bmod p)]_{p-1}\in[0,p-2],
 \qquad
 L_{p,e}(u)=
 \left[p^{-1}\log(u^{p-1})\right]_{p^{e-1}}
          \in[0,p^{e-1}-1]
 \quad(2\le e\le E),
\]
where brackets select least nonnegative residues and the logarithm in the second expression is the usual \(p\)-adic logarithm on \(1+p\mathbb Z_p\). Write
\[
 L_{p,e}(u)=\sum_{k=0}^{e-2}d_k(u)p^k,\qquad 0\le d_k(u)<p.
\]
At \(e=2\) the wild digit is the Fermat quotient \((u^{p-1}-1)/p\bmod p\). The tame and full wild coordinates are additive modulo \(p-1\) and \(p^{e-1}\), respectively.

A digit box specifies intervals in distinct coordinates among \(T_p,d_0,\ldots,d_{e-2}\). Its grid volume is the product of the proportions of allowed residues in these coordinates. We allow at most \(R\) such intervals. We also allow a box consisting of a tame-coordinate interval and an interval in the **whole** wild coordinate \(L_{p,e}\), rather than in its separate digits, with volume the product of the two proportions.

Here is the uniform normality statement. Fix \(0<\varepsilon<1/3\). There is a set of \(O(X^\varepsilon)\) exceptional candidate primes, common to every tested \(n,e\) and every box, outside which the following results hold.

* For the integer factors \(1,\ldots,n\), the number of factors in any allowed box of volume \(v_B\) is
\[
                             (v_B+o(1))n ,
 \tag{2}
\]
uniformly in all the parameters described above.
* For prime factors counted with their valuations in \(n!\), there is joint box normality on the part supported on large prime bases \(Y_0\le \ell\le n\), where
\[
 B_X=\lceil C_0 RK/\varepsilon\rceil,\qquad
 Y_0=2^{\lceil B_X\log_2\log X\rceil},\qquad
 \Delta_X(n)=\log\frac{\log n}{\log Y_0}\longrightarrow\infty.
 \tag{3}
\]
Here \(C_0\) is a sufficiently large absolute constant. The weight of this large-base part is
\[
 W_L(n)=\sum_{Y_0\le\ell\le n,\ \ell\ {\rm prime}}v_\ell(n!)
                  =(1+o(1))n\Delta_X(n).
\]
Its weighted box count is \((v_B+o(1))W_L(n)\). In particular the **whole** prime-weighted distribution, of weight
\(\Omega_n=\sum_{\ell\le n}v_\ell(n!)\sim n\log\log n\), is normal if \(\log(RK)=o(\log\log X)\). Without that restriction the remaining small-base weight fraction is at most
\[
                         \frac{\log(RK)}{\log\log X}+o(1);
 \tag{4}
\]
only that fraction is uncontrolled.
* For example \(R=E\) gives joint normality of **all** the tame and separate wild digits when \(E^2A\log\log X=o(\log X)\). A fixed \(R\) gives individual or any bounded number of digit tests under \(EA\log\log X=o(\log X)\). For fixed depth, this latter height range includes \(p\le\exp(o((\log X)^2/\log\log X))\), beyond every particular polynomial band. The whole prime-weighted version at fixed polynomial height and fixed depth has no loss in (4).

Below we show how the actual prime-power congruence converts this into an integer carry statement, uniformly at all surviving witnesses.

## 1. Characters of the true residue group

For a unit modulo \(p^e\), the two coordinates \((T_p,L_{p,e})\) are well-defined: if two unit representatives agree modulo \(p^e\), their ratio is in \(1+p^e\mathbb Z_p\), and its logarithm divided by \(p\) vanishes modulo \(p^{e-1}\). The tame coordinate is likewise unchanged. The wild map has a generator at \(1+p\), since \(p^{-1}\log((1+p)^{p-1})\) is a \(p\)-adic unit. Together the two maps identify
\[
                 (\mathbb Z/p^e\mathbb Z)^\times
                  \ \simeq\ C_{p-1}\times C_{p^{e-1}}.
\]
For instance the common kernel is trivial: a unit congruent to 1 modulo \(p\) with wild coordinate zero has \((p-1)\)-st power 1 modulo \(p^e\), and the principal-unit group has \(p\)-power order coprime to \(p-1\). The sizes now give the isomorphism. Thus the Fourier characters of these coordinates are the ordinary Dirichlet characters modulo \(p^e\). Every nonprincipal character induces a unique primitive character of conductor \(p^h,\ 1\le h\le e\). The values of this primitive character on units agree, and both functions extend by zero on multiples of \(p\). All characters needed at every tested depth are therefore covered by a single primitive-character inventory with conductors at most \(Q=P^E\).

For a cyclic group of order \(q\), the normalized discrete Fourier coefficients of an interval indicator have sum of absolute values \(O(\log(2q))\): the constant coefficient is at most one, and the coefficient at a nonzero frequency \(a\) is \(O(1/\min(a,q-a))\) by the geometric sum. A digit interval \(d_k\in[a,b)\) is a single interval \([ap^k,bp^k)\) modulo \(p^{k+1}\), lifted periodically to the whole wild coordinate. The Fourier support of the lift uses only the corresponding multiples of the lower-level frequencies, with the same sum of absolute values. Products of indicators convolve the Fourier coefficients, so there is a fixed absolute \(C_1>1\) such that an allowed box function satisfies
\[
                  \|\widehat{\mathbf1_B}\|_1
                      \le (C_1 E\log P)^R .
 \tag{5}
\]
A box in the full wild coordinate and tame coordinate has the same bound with \(R=2\). Its constant Fourier coefficient is its grid volume: the base-\(p\) digits of a uniformly chosen residue modulo \(p^{e-1}\) are independent uniform digits, and the tame coordinate is independent of them. Translation of the box function by any group element preserves both the constant coefficient and the bound (5), even when addition with carries means the translated function is not itself a digit box.

## 2. A single exceptional-prime set controlling prime prefixes

Use the classical multiplicative large sieve for primitive characters:
\[
 \sum_{q\le Q}\frac q{\varphi(q)}
       \sum_{\chi\bmod q}^{*}
       \left|\sum_{u\le M}b_u\chi(u)\right|^2
                  \le (M+Q^2)\sum_{u\le M}|b_u|^2 .
 \tag{6}
\]
For the analytic input, see [Montgomery–Vaughan, *The large sieve* (1973)](https://doi.org/10.1112/S0025579300004708) ([paper text](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf)). The stated multiplicative version follows immediately from their additive large sieve: the transform of a primitive character uses its Gauss sum of modulus \(\sqrt q\); summing the squared transforms over primitive characters is bounded above by summing over all characters modulo \(q\), and finite orthogonality with weight \(q/\varphi(q)\) reduces to the additive sum over reduced fractions of denominators at most \(Q\). These fractions are \(Q^{-2}\)-separated.

Put
\[
                         \eta=(C_1 E\log P)^{-2R}.
\]
By (1) and (3), \(Y_0=X^{o(1)}\), while \(Y_0\to\infty\). Partition the prime arguments from \(Y_0\) to \(2X\) into dyadic bands \([Y,2Y)\), retaining the entire last band for estimates. Let \(L\) be the number of primes in a band; the prime number theorem gives \(L\asymp Y/\log Y\) uniformly as \(Y\ge Y_0\to\infty\). List these primes in increasing order and pad the list by dummy zeros to the next power of two. Its binary interval decomposition has \(J=O(\log Y)\) levels. At each level the prime blocks are disjoint; every prefix of the original list is a disjoint union of at most \(J\) blocks.

For a given band put
\[
                 s=\left\lceil\frac{2\log Q}{\log(2Y)}\right\rceil,
                 \qquad M=(2Y)^s\ge Q^2.
\]
For a block \(I\) of the prime list containing \(L_I\) actual primes, expand
\[
 \left(\sum_{\ell\in I}\chi(\ell)\right)^s
                         =\sum_{u\le M} b_{u,I}\chi(u).
\]
The coefficients count ordered products of \(s\) primes. By unique factorization \(b_{u,I}\le s!\), and so \(\sum_u b_{u,I}^2\le s!L_I^s\). Apply (6) to these coefficients. The weight \(q/\varphi(q)\ge1\), so its bound also controls the unweighted subset of characters under consideration. At any one level \(\sum_I L_I^s\le L^s\), as the counts \(L_I\) sum to \(L\). Summing all levels gives
\[
 \sum_{I}\sum_{\chi\ {\rm primitive},\ {\rm cond}(\chi)\le Q}
          \left|\sum_{\ell\in I}\chi(\ell)\right|^{2s}
                       \le 2M s! J L^s .
 \tag{7}
\]
Dummy entries are omitted from these sums. If a primitive character has some prime prefix in the band with character sum of absolute value exceeding \(\eta L\), at least one dyadic block has sum exceeding \(\eta L/J\). Hence the number of such bad primitive characters for this band is at most
\[
       2J\,s!\left[\frac{2Y}{L}\frac{J^2}{\eta^2}\right]^s .
 \tag{8}
\]
We bound this uniformly even though \(s\) grows. Since \(Y\ge Y_0\),
\[
 s\le \frac{2K\log(4X)}{B_X\log\log X}+1.
\]
Also \(\log s\le\log\log X+O_\varepsilon(1)\), \(\log\log Y=O(\log\log X)\), and \(\log\eta^{-1}=O(R\log\log X)\), the last from \(EA\le o(\log X/\log\log X)\) and \(E,A\le K\). The logarithm of (8) is at most
\[
 \log(2J)+s\{\log s+3\log\log Y+2\log\eta^{-1}+O(1)\}
 \le O(RK/B_X)\log X+o(\log X).
\]
The term from the ceiling in \(s\) is \(O(R\log\log X)=o(\log X)\) by (1). Choosing \(C_0\) sufficiently large in (3), the bound is at most \((\varepsilon/2+o(1))\log X\). There are \(O(\log X)\) bands. Consequently at most \(O(X^\varepsilon)\) candidate primes have even one nonprincipal character at any depth with an excessive prime-prefix sum in any tested band: the primitive conductor identifies the underlying prime, and the same primitive character accounts for all its induced versions.

Outside this common exceptional set, every nonprincipal character at every tested depth has sum at most \(2\eta L\) in absolute value on any subinterval of the prime band, by taking the difference of two prefix sums. For intervals whose arguments are units modulo \(p\) (as will always hold when \(\ell\le n<p\)), Fourier expansion and (5) now show that for every allowed box, or any translate of its indicator by a group element, its count over such a prime subinterval is its length in primes times \(v_B\), with error
\[
                    O(\eta L(C_1E\log P)^R)=O(\theta L),
              \qquad \theta=(C_1E\log P)^{-R}.
 \tag{9}
\]
In particular \(\theta\ll(\log X)^{-2}\). This statement is uniform over the intervals, the translate, the box, the depth and the nonexceptional candidate primes.

## 3. From primes to all integer factors via the largest prime factor

We first dispose of the integers \(j\le n\) with all prime factors below \(Y_0\). Their number is \(o(n)\) by an elementary logarithmic mass argument. For \(j>\sqrt n\) of this type,
\[
 \sum_{q<Y_0}v_q(j)\log q=\log j>\tfrac12\log n,
\]
where the sum is over primes. Summing the left side over all \(j\le n\) costs at most
\[
 n\sum_{q<Y_0}\frac{\log q}{q-1}=O(n\log Y_0)
\]
by the usual weighted prime harmonic sum. Thus the number of these smooth integers is at most \(\sqrt n+O(n\log Y_0/\log n)=o(n)\). This avoids any uniform smooth-number asymptotic.

Every other integer \(j\le n\) has a unique representation
\[
 j=m\ell,\qquad \ell=P^+(j)\ge Y_0,\qquad
 m\le n/Y_0,\quad \max(Y_0,P^+(m))\le\ell\le n/m,
 \tag{10}
\]
where \(P^+(m)\) is the largest prime factor, with \(P^+(1)=1\). The representation stays unique when the largest prime occurs with multiplicity. Fix \(m\). Multiplication by \(m\) translates the tame and full wild residue coordinates, since \(j\le n<p\) makes \(m\) a unit. Apply (9) to the prime interval in (10), splitting it into the dyadic bands. This counts those \(m\ell\) lying in a digit box, with the expected fraction \(v_B\). The total error for this \(m\) is
\[
                     O\!\left(\theta\frac{n/m}{\log(n/m)}\right),
\]
because the prime-band counts up to \(n/m\) (including a possible partially used last band) sum to \(O(\pi(2n/m))\). Summing over \(m\) in (10), the total error is at most
\[
 O\!\left(\theta n\sum_{m\le n/Y_0}\frac1{m\log(n/m)}\right)
       = O(\theta n\log n/\log Y_0)=o(n).
\]
The main terms count each nonsmooth integer exactly once. The discarded \(o(n)\) smooth integers can affect a box count by at most \(o(n)\) without Fourier amplification. This proves (2), including the growing height and depth range (1).

## 4. Prime-weighted digits: large bases have their full expected weight

For fixed physical \(n\), the weights \(v_\ell(n!)\) are nonnegative and nonincreasing as the prime argument \(\ell\) increases, by Legendre's formula. Within a dyadic band \([Y,2Y)\), they are at most \(n/(Y-1)\). Apply summation by parts to the prime-prefix error (9) for the same box: the weighted error in this band, including a partial prefix if needed, is \(O(\theta n/\log Y)\). Summing bands \(Y_0\le Y\le n\), the reciprocal logarithms are \(O(1+\Delta_X(n))\), so the error is \(o(n\Delta_X(n))\).

For completeness,
\[
 \sum_{Y_0\le\ell\le n}v_\ell(n!)
   =n\sum_{Y_0\le\ell\le n}\frac1{\ell-1}
      +O\!\left(\sum_{\ell\le n}(1+\log n/\log\ell)\right)
   =n\Delta_X(n)+O(n).
\]
Here the weighted sums are over primes; the displayed error is \(O(n)\) by splitting at \(\sqrt n\) and using the prime number theorem (a sharper error is unnecessary), and the final equality uses Mertens' prime harmonic asymptotic. Since \(\log Y_0=o(\log n)\), \(\Delta_X(n)\to\infty\) uniformly in physical rows. This proves the claimed large-base weighted box normality. The same argument without the lower cutoff gives \(\Omega_n=n\log\log n+O(n)\). The discarded small-base fraction is
\[
 1-\frac{W_L(n)}{\Omega_n}
        =\frac{\log\log Y_0}{\log\log X}+o(1)
        =\frac{\log(RK)}{\log\log X}+o(1),
\]
using (3), fixed \(\varepsilon,C_0\), and \(\log\log\log X=o(\log\log X)\). This gives (4) and the whole-weight statement. More precisely the whole weighted fraction in any box lies between
\[
 v_B\,\frac{W_L(n)}{\Omega_n}-o\!\left(\frac{W_L(n)}{\Omega_n}\right)
 \quad\text{and}\quad
 v_B\,\frac{W_L(n)}{\Omega_n}
       +\left(1-\frac{W_L(n)}{\Omega_n}\right)
       +o\!\left(\frac{W_L(n)}{\Omega_n}\right).
\]
No assertion on the distribution of the very small prime-base digits is needed for these bounds.

## 5. Exact integral carries at actual prime-power owners

Now impose the actual depth-\(e\) divisibility \(p^e\mid n!+c\); for large \(n\) the fixed nonzero \(c\) is a \(p\)-unit. Additivity of the genuine coordinates gives
\[
 \sum_{j=1}^n T_p(j)\equiv T_p(-c)\pmod{p-1},\qquad
 \sum_{j=1}^n L_{p,e}(j)\equiv L_{p,e}(-c)\pmod{p^{e-1}}.
\]
In the first expression the ordinary nonnegative tame carry
\[
              C_T=\frac{\sum_j T_p(j)-T_p(-c)}{p-1}
\]
is an integer. Write \(L_{p,e}(-c)=\sum_{k=0}^{e-2} t_k p^k\), with canonical target digits. The column carries of the wild coordinate are likewise integers, given by
\[
 \kappa_{-1}=0,\qquad
 \kappa_k=\frac{\sum_j d_k(j)+\kappa_{k-1}-t_k}{p}
             \quad(0\le k\le e-2).
 \tag{11}
\]
The congruence modulo \(p^{e-1}\) ensures this recursively, starting at the least digit. These carries are nonnegative and at most \(n\): at each step a negative numerator would be strictly between \(-p\) and zero, impossible for a multiple of \(p\), and the upper bound follows by induction from \(d_k(j)\le p-1\). Similarly \(0\le C_T\le n\).

Take the fixed value \(R=2\) in the preceding theorem; a box constraining only one digit is allowed. By integrating the uniform interval count (2) over the possible digit thresholds, the mean of each canonical digit, normalized by its digit modulus, is \(1/2+o(1)\), uniformly over \(k\le e-2\) and all physical rows and nonexceptional candidate primes. At finite modulus its uniform mean is \((p-1)/(2p)\) for the wild digits and \((p-2)/(2(p-1))\) for the tame digit; these are \(1/2+o(1)\). Since \(\kappa_{k-1}/p\le n/p<1\) and \(t_k/p\le1\), it follows directly from (11) that
\[
              \boxed{C_T=(1/2+o(1))n,\qquad
                \kappa_k=(1/2+o(1))n
                    \quad(0\le k\le e-2).}
 \tag{12}
\]
The hypothesis for this **every column** conclusion is just \(K\log\log X=o(\log X)\); full growing-dimensional joint normality is not required to control each individual mean. If desired, the same argument applied to the normalized full wild coordinate gives the highest-column carry \((\sum_j L_{p,e}(j)-L_{p,e}(-c))/p^{e-1}\), equal to \(\kappa_{e-2}\).

There are exact prime-coordinate versions: replace every sum over \(j\) by \(\sum_{\ell\le n}v_\ell(n!)\) applied to the corresponding coordinate or digit. Complete multiplicative additivity gives the same congruences, so all resulting carries are integers between 0 and \(\Omega_n\). The total carried-in contribution in one column, divided by \(p\), is at most \(\Omega_n/p=O(\log\log n)\), negligible on both the scale \(\Omega_n\) and \(n\Delta_X(n)\). Using the large-base weighted mean from Section 4 and nonnegativity of the other digits, at \(R=2\),
\[
 \boxed{\begin{aligned}
 (1/2-o(1))\,n\Delta_X(n)
 &\le C_T^{\rm prime},\ \kappa_k^{\rm prime}\\
 &\le \Omega_n-(1/2-o(1))\,n\Delta_X(n)
                 \qquad(0\le k\le e-2).
 \end{aligned}}
 \tag{13}
\]
Here \(\Delta_X(n)=\log(\log X/(K\log\log X))+O_\varepsilon(1)\to\infty\). If \(K=(\log X)^{o(1)}\), in particular for every fixed polynomial height exponent and fixed depth, the whole prime-weighted distribution is normal; then all these carries are
\[
                         (1/2+o(1))\,\Omega_n
                              =(1/2+o(1))n\log\log n.
 \tag{14}
\]
Equations (12)–(14) concern canonical column carries, not arbitrary signed lifts or the distinct inverse-product carry conventions. For \(e=2\) the wild carry in (12) is literally \((\sum_{j\le n}[q_p(j)]_p-[q_p(-c)]_p)/p\), and the prime version uses the factorial prime valuations as weights. The canonical prime-coordinate sum exceeds the sum over individual integer factors by their accumulated internal carry, consistent with the two different scales in (12) and (14).

Finally we transfer the uniform candidate-prime theorem to actual witnesses on density-one factorial rows. A fixed prime \(p>X\) has at most \(O(X^{2/3})\) physical rows in \([X,2X]\), \(n<p\), with even \(p\mid n!+c\). Indeed, for two consecutive such rows \(n,n+h\), dividing the congruences gives \(\prod_{i=1}^h(n+i)-1\equiv0\bmod p\). The shifted product polynomial has degree \(h\), hence for each \(h\) at most \(h\) distinct starts modulo \(p\) (the physical starts are distinct). Summing \(h\le X^{1/3}\) and using the total length budget for larger gaps proves the bound. This elementary multiplicity bound is also used in [the actual-owner residue theorem](factorial-actual-owner-small-residue.md). The exceptional prime set from Section 2 is therefore responsible for at most \(O(X^{2/3+\varepsilon})=o(X)\) actual owner rows, including at all tested lift depths simultaneously. Summing dyads gives the asserted density-one interpretation on actual rows.

In particular a singleton exterior square owner in these polynomial or wider specified height bands cannot have an atypically small canonical tame or wild carry on the retained rows; it must satisfy (12), and (14) at fixed polynomial heights. This is a true depth-specific digit test and does not require a second contact, a rational anchor, abc, or a hypothesis about the first-digit phase. The typical large carries are compatible with actual divisibility. The general estimate needed to count how often the typical carries realize the exact modular target, including isolated owners at uncontrolled intermediate heights, is still open. Nothing here establishes fixed-shift squarefree infinitude or solves Erdős #1102.
