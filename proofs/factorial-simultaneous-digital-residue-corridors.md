# Near-total factorial residue exclusion at many anchors on the same primes

*AI-assisted partial proof, 19 December 2026. The exclusions are for one selected prime at each factorial row, not for all divisors of the row.*

There is an effective choice of \(X^{1-o(1)}\) primes \(p\in[X,2X]\) on which the following statement holds simultaneously. Let \(Z=\log\log\log X\), choose an odd prime \(\ell\in[Z^2,2Z^2]\), and, for a sufficiently small absolute constant \(b>0\), set
\[
 Y=\lfloor b\log X/\ell\rfloor,\quad
 \rho=e^{-\sqrt Z},\quad
 E=\lfloor\rho\log Y\rfloor,\qquad
 H=\lfloor Y^{1+\rho}\rfloor .
\]
Use all reduced rational anchors \(0<a/e<1\) with \(e\le E\), centered at \(\lfloor ap/e\rfloor\), and also the two endpoint anchors \(0,p-1\). For each center take the integer window of radius \(H\), intersected with \([0,p-1]\). On *every* subinterval \(I\) of any such window with \(|I|\ge H\sqrt\rho\), for each residue \(c\not\equiv0\bmod p\),
\[
 \#\{n\in I:p\mid n!+c\ \hbox{or}\ p\mid n!-c\}
                          \le \frac{|I|}{\ell}(1+o(1)).
 \tag{1}
\]
This is uniform in all selected primes, centers, subintervals and \(c\). There is no bound on the height of an integer lift of \(c\). The construct gives \(E=(\log\log X)^{1-o(1)}\), \(H=(\log X)^{1+o(1)}\), and \(H/\log X\to\infty\). The same selected prime gives the rejection for all the anchors, rather than one anchor chosen per denominator. The potentially remaining offsets depend on the residue character of \(c\); (1) does not provide one common rejected set for all choices of \(c\).

## 1. Select one higher-residue character with only one small exceptional prime

Take \(K=\mathbb Q(\zeta_\ell)\) and \(L=K(q^{1/\ell}:q\le Y,\ q\text{ prime})\). The prime radicands are independent in \(K^\times/K^{\times\ell}\). Indeed the valuations above each prime \(q\) of its rational radicand \(q\) are its ramification index, prime to \(\ell\) since \([K:\mathbb Q]=\ell-1\); the other rational radicands are units there. Kummer theory gives \(\operatorname{Gal}(L/K)\cong C_\ell^{\pi(Y)}\). Prescribe an automorphism in this group that is trivial on each odd radicand and nontrivial on \(2^{1/\ell}\), then take its conjugacy class in \(\operatorname{Gal}(L/\mathbb Q)\). All elements of that class have the same two stated properties and are trivial on \(K\). Thus each prime in the class splits in \(K\), and an order-\(\ell\) multiplicative character \(\chi\) modulo \(p\) satisfies
\[
 \chi(q)=1\quad(3\le q\le Y,\ q\text{ prime}),\qquad
 \chi(2)\text{ has order }\ell,\qquad \chi(-1)=1 .
 \tag{2}
\]
No computation of this character is needed.

For the prime count we verify the abelian-subgroup hypotheses of [Thorner–Zaman, Theorem 1.4](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-p.pdf). At primes of \(K\) not above \(\ell\) the conductor exponent is at most one by tameness, and ramification outside the listed rational primes and \(\ell\) is excluded by the binomial discriminants. At \(\ell\), the normalized ramification index of \(K\) is \(\ell-1\); the local logarithm identifies \(U_2=1+\mathfrak p_\ell^2\) with \(\mathfrak p_\ell^2\), and raising to the \(\ell\)-th power maps onto \(U_{\ell+1}\). Thus characters of order dividing \(\ell\) have local conductor exponent at most \(\ell+1\), by local reciprocity. In particular the logarithm of the maximum Hecke conductor norm is \(O(\ell\,\vartheta(Y)+\ell\log\ell)\). Also \(\log D_K\le(\ell-1)\log\ell\). Taking \(b\) sufficiently small makes the theorem's relative error a small absolute constant at both endpoints of the dyad; the factors involving the base degree are \(o(\log X)\) in the range condition.

An exceptional real character in the \(\ell\)-group can only be the trivial character, whose \(L\)-function is \(\zeta_K\). If this has a relevant exceptional zero, the effective Stark bound as quoted in [Thorner–Zaman, (1-4)](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-p.pdf) applied to \(K\) gives \(\log((1-\beta)^{-1})=O(\ell\log\ell)\). As \(\ell\asymp Z^2\), this implies \((1-\beta)\log X\to\infty\); the exceptional term is negligible here. The main dyadic increment therefore gives \(\gg X/([L:\mathbb Q]\log X)\) eligible primes. Finally \(\log[L:\mathbb Q]=O(\pi(Y)\log\ell+\log\ell)=o(\log X)\), giving the announced count.

## 2. A uniform binary digit discrepancy estimate

Put \(F(n)=v_2(n!)=n-s_2(n)\) for \(n\ge0\), where \(s_2\) is the binary digit sum. For \(t=j/\ell\), \(1\le j<\ell\), a sum of \(e^{2\pi i t F(n)}\) over an aligned dyadic block of length \(2^k\), divided by its length, has magnitude
\[
                   \prod_{i=0}^{k-1}|\cos(\pi(2^i-1)t)|.
\]
This follows by separating the independent low binary digits; the higher digits give a constant phase.

In any run of \(O(\log\ell)\) consecutive indices some \(\|(2^i-1)t\|\ge1/16\), with an absolute implied constant. Otherwise, comparing the two consecutive errors \(2(2^i-1)t-(2^{i+1}-1)t=-t\) gives \(\|t\|<3/16\), and then all centered representatives of \(2^i t\) in the run lie strictly between \(-1/4\) and \(1/4\). Each successive representative exactly doubles the preceding one, with no wrap; their first nonzero magnitude is at least \(1/\ell\), bounding the run length. Thus for any nonzero mode the original sum over an arbitrary integer interval \(J\subset[0,\infty)\) has magnitude
\[
                 O\bigl(|J|^{1-\tau}\bigr),\qquad
            \tau=b_0/\log\ell
 \tag{3}
\]
for an absolute \(b_0>0\). The dyadic decomposition uses at most two blocks of each size; its geometric factor is uniformly bounded. The magnitude is uniform in the start, which will be essential below.

## 3. The same estimate at each rational window

Write \(n_0=\lfloor ap/e\rfloor\), \(r=ap-en_0\) at an interior anchor. The step at offset \(i\) obeys
\[
                   n_0+i\equiv (ei-r)/e\bmod p .
\]
Here \(1\le r<e\), since \(p>e\) and \(a/e\) is reduced, so \(ei-r\ne0\) for integral \(i\). Its magnitude is at most \(e(H+1)\ll p\) in the window. Factor the step numerator into its power of \(2\), odd primes at most \(Y\), and odd primes exceeding \(Y\); the middle factors and the sign contribute no character by (2). The cumulative contribution of the last factors is constant between steps with such an odd prime divisor, with no restriction on the phase changes at exceptional steps. Their number is
\[
 O\!\left(H\sum_{Y<q\le e(H+1)}\frac1q+\pi(e(H+1))\right)
                          =O(H\rho)
 \tag{4}
\]
uniformly over all the denominators. Indeed every \(q>Y\) is coprime to \(e\) and divides at most \(O(H/q+1)\) steps. The prime harmonic sum is \(O(\rho)\) by the prime number theorem with its classical error term (or quantitative Mertens), because
\(\log(e(H+1))-\log Y=O(\rho\log Y)\). Also \(\pi(e(H+1))/H=O(E/\log Y)=O(\rho)\).

If \(e\) is odd, choose an integer \(B\ge H+1\) satisfying \(eB\equiv-r\bmod 2^K\), where \(2^K>e(H+1)\). Then \(v_2(ei-r)=v_2(B+i)\) at every step: their residues coincide up to the odd factor \(e\), and the numerator is nonzero with magnitude less than \(2^K\). The cumulative smooth phase on each segment between exceptions is a constant times \(\chi(2)^{F(B+i)}\). It has the bound (3) at every nontrivial Fourier mode. If \(e\) is even, \(r\) is odd, so \(ei-r\) is odd, and the cumulative smooth phase advances by \(\chi(2)^{-v_2(e)}\) at each step. Since \(1\le v_2(e)\le\log_2 E<\ell\), this has exact period \(\ell\). Its nontrivial mode sums are bounded by \(O(\min(|J|,\ell))\), which is \(O(|J|^{1-\tau})\) for the same \(\tau=b_0/\log\ell\) after adjusting the absolute constant.

At the lower endpoint the same proof is just the factorial step \(i\); (4) holds with no denominator. At the upper endpoint use Wilson reflection, which inverts \(\chi(n!)\) because \(\chi(-1)=1\). All estimates concern \(n<p\).

Now partition \(I\) by its exceptional steps. There are \(O(H\rho+1)\) constant-phase segments, so concavity applied to (3) bounds each mode by
\[
     O\!\left(|I|\left(\frac{H\rho+1}{|I|}\right)^\tau\right)
       =O\bigl(|I|\exp(-b_1\sqrt Z/\log Z)\bigr).
\]
The displayed equality uses \(|I|\ge H\sqrt\rho\), \(\ell\asymp Z^2\), with absolute \(b_1>0\). This is \(o(|I|/\ell)\). Fourier inversion now gives \(|I|/\ell+o(|I|/\ell)\) occurrences of each value of \(\chi(n!)\), uniformly over the promised intervals. An actual hit with either sign forces the same character value \(\chi(c)\), which proves (1). This is an obstruction to those prime divisors, not a squarefreeness theorem.
