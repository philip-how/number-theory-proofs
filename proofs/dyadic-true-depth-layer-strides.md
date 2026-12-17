# True Wieferich depths in the strides of exact cyclotomic layers

*AI-assisted proof note. These are congruences for weighted factorizations of actual layers, not estimates for the number of Wieferich primes.*

For an odd prime \(r\), let \(\log_r\) denote the \(r\)-adic logarithm and \(\kappa_r=v_r(2^{r-1}-1)\). The identities below recover \(\kappa_r\) from the prime strides of a layer. The stride of a primitive prime of order \(N\) is \((p-1)/N\).

## One prime-power rank in a fixed plus color

Fix \(s\ge0\), put \(A=2^{2^s}\), \(D=2^{s+1}\), and let
\[
 M_j=\frac{A^{r^j}+1}{A^{r^{j-1}}+1},\qquad j\ge1 .
\]
Remove from \(M_j\) its single imprimitive factor \(r\) if \(r\mid A+1\), and call the resulting integer \(U_j\). The factor claim follows by LTE. All primes \(p\mid U_j\) have exact order \(D r^j\) for 2: any other prime dividing the denominator cancels with unchanged valuation by LTE; the remaining orders have the full dyadic part and odd part \(r^j\). Write
\[
 S_j=\sum_{p\mid U_j}v_p(U_j)\frac{p-1}{D r^j}.
\]
Let \(\omega\) be the Teichmüller unit of 2, \(\Omega=\omega^{2^s}\), and \(L=\log_r 2\). Then
\[
 S_j\equiv
 \begin{cases}
 \dfrac{r-1}{2r}\dfrac{\Omega}{1+\Omega}L &\Omega\ne-1,\\[4pt]
 \dfrac{r-1}{4r}L &\Omega=-1
 \end{cases}\pmod {r^j}. \tag{1}
\]
The second case at \(r=3\) holds modulo \(r^{j-1}\) instead. In particular \(v_r(S_j)=\kappa_r-1\) for all \(j\ge\max(\kappa_r,2)\).

To see (1), expand the integer factorization: \(S_j\equiv(U_j-1)/(D r^j)\bmod r^j\). Set \(x=2^s r^{j-1}L\), of valuation \(a=j-1+\kappa_r\). When \(\Omega\ne-1\),
\[
 U_j-1=\frac{\Omega\exp(x)}{1+\Omega\exp(x)}(\exp((r-1)x)-1)
       \equiv \frac{\Omega}{1+\Omega}(r-1)x\pmod{r^{2a}}.
\]
When \(\Omega=-1\), one has \(U_j=f(rx)/f(x)\) with \(f(x)=(\exp x-1)/x\), and \(U_j-1\equiv(r-1)x/2\bmod r^{2a}\) for \(r\ge5\), or modulo \(r^{2a-1}\) for \(r=3\) by the denominator in the quadratic tail. These p-adic estimates follow directly from the exponential series and Legendre's bound for factorial valuations. Divide by \(D r^j\). As \(v_r(L)=\kappa_r\), the constants have the claimed exact valuation. Once the dyadic power has killed the 2-primary part of \(\omega\), these constants are periodic in the color \(s\) for fixed \(r\).

## Simultaneous depths in one exact binary layer

Let \(N\) have at least two distinct prime factors, and let \(A>1\) be an integer with \(A\equiv1\) modulo every prime dividing \(N\) (when \(2\mid N\), it suffices instead that \(A\) be even). Then every prime \(p\mid \Phi_N(A)\) has exact order \(N\) for \(A\). Indeed for \(q\mid N\) with \(q\mid A-1\), the only possible nontrivial cyclotomic levels divisible by \(q\) are \(q\)-powers, by LTE; \(2\) cannot divide when \(A\) is even. At other primes reduction of the roots of unity is separable.

Put \(S_N(A)=\sum_{p\mid\Phi_N(A)}v_p(\Phi_N(A))(p-1)/N\). For each odd \(r\mid N\) with \(j=v_r(N)\),
\[
        S_N(A)\equiv \frac{\varphi(N)}{2N}\log_r A\pmod{r^j}. \tag{2}
\]
Write \(m=N/r^j>1\) and \(y=r^{j-1}\log_r A\). The denominator in
\(\Phi_N(A)=\Phi_m(\exp(ry))/\Phi_m(\exp y)\)
is an \(r\)-unit because \(r\nmid m\) and \(\Phi_m(1)\) is either 1 or a prime dividing \(m\). The classical reciprocal-polynomial derivative identity
\(\Phi_m'(1)/\Phi_m(1)=\varphi(m)/2\)
gives \(\Phi_N(A)-1\equiv (r-1)\varphi(m)y/2\bmod r^{2v_r(y)}\). Dividing by \(N\) and expanding the prime factorization proves (2).

Here is how to place many true base-2 depths into the **same exact layer**. Take a nonempty finite target set \(\mathcal R\) of odd primes in \([Y,2Y)\). Start with \(\mathcal R\cup\{2\}\) and close downward under prime factors of \(q-1\), obtaining the finite set \(\mathcal P\). Put \(M=\operatorname{lcm}_{q\in\mathcal P}(q-1)\). Take an even \(N\) of support exactly \(\mathcal P\), with \(j_r=v_r(N)\ge\kappa_r\) for targets \(r\). Then \(A=2^M\) satisfies the hypotheses and \(\operatorname{rad}(M)\mid\operatorname{rad}(N)\). In fact \(\Phi_N(2^M)=\Phi_{MN}(2)\): a root of order \(h\) maps under the \(M\)-th power to order \(h/\gcd(h,M)\), and that order equals \(N\) only for \(h=MN\) under this support condition. The layer is therefore an exact layer of \(2^{MN/2}+1\).

Every added odd prime is below \(Y\). Also for different target primes \(r,t\) in this dyadic range, \(r\nmid t-1\), since the only possible multiple below \(2r\) would make \(t=r+1\) even. It follows that \(r\nmid M\) and \(v_r(\varphi(N/r^{j_r}))=0\) for every target. Dividing (2) by the \(r\)-unit \(M\), the single actual base-2 stride sum
\[
 S_{MN}(2)=\sum_{p\mid\Phi_{MN}(2)}v_p(\Phi_{MN}(2))\frac{p-1}{MN}
\]
has \(v_r(S_{MN}(2))=\kappa_r-1\) at every target \(r\) simultaneously. If \(r\) is ordinary, some actual factor has \(v_r(p-1)=v_r(MN)\) and valuation in the layer coprime to \(r\). For larger \(\kappa_r\), at least one factor has \(v_r((p-1)/(MN))\le\kappa_r-1\), not necessarily equality: the smaller valuations may cancel in the weighted sum.

The higher-order analytic expansion here is classical. With \(x=\log_r A\), the Möbius product and \(\log((e^z-1)/z)\) give the local series with coefficients \(\varphi(N)x/2+B_{2h}J_{2h}(N)x^{2h}/((2h)(2h)!)\) summed over \(h\ge1\), with the classical Jordan functions \(J_{2h}\). Compare [Herrera-Poyatos and Moree, Theorem 3.3 and equation (3.9)](https://arxiv.org/pdf/1805.05207), in turn crediting Lehmer. The application here is to the weighted strides of an exact binary layer.

Ordinary and repeated factors both enter the same sums. Even at arbitrarily high fixed local precision one can reproduce the rank-prime statistics while adding prescribed repeated primes if one varies the base: lift any primitive root of order \(N\) at chosen primes \(p\equiv1\bmod N\) to the desired exact cyclotomic valuations by Hensel and CRT, keeping the base fixed modulo the prescribed rank-prime powers. This observation does not vary base 2 in (1) or (2); it explains why the stride congruences alone do not exclude a genuine fixed-base singleton.
