# Near-full normalized digits in actual mixed-rank cyclotomic layers

*AI-assisted proof note. The digit obstruction below is unconditional. Its implication for actual first-power companions requires a restriction on the repeated-factor digits; it does not prove a fixed-shift squarefree-infinitude result.*

Let \(r\) be a sufficiently large odd prime, \(j\ge1\), \(h=v_r(2^{r-1}-1)\), and \(\lambda=(2^{r-1}-1)/r^h\bmod r\). For \(w\) in a range \(w\ll\sqrt{\log r}\), use the actual layer
\[
 U_w=\Phi_{2wr^j}(2),\qquad
 S_w=\frac{\log_r U_w}{2r^{h+j-1}}\bmod r .
\]
All its prime factors have exact order \(2wr^j\) at base 2. Indeed an imprimitive prime would have to be \(r\), since it is the largest prime dividing the index, and then \(r\) would have order \(2w\) and divide \(2^w+1<r\). Each repeated prime in the layer is therefore an actual base-2 Wieferich prime, by LTE. Centered representatives of residue classes are denoted by \(\langle\ \rangle\).

For every fixed degree \(D\) and any polynomial \(P\in\mathbb F_r[w]\) of degree at most \(D\), there is a \(w\le(\pi/(2\sqrt{\log2})+o_D(1))\sqrt{\log r}\) such that
\[
 |\langle S_w-P(w)\rangle_r|
   \ \ge\ r\exp\!\left[-\left(\frac{\pi\sqrt{\log2}}2+o_D(1)\right)
                                 \sqrt{\log r}\right].
\]
This is uniform in \(j\), with no size assumption about the prime factors of \(U_w\).

## Exact logarithm and prime-order denominators

Write \(w=2^s m\), \(m\) odd. Möbius inversion of consecutive pure-ray quotients gives the exact identity
\[
 U_w=\prod_{d\mid m}
 \left(\frac{1+2^{2^s d r^j}}{1+2^{2^s d r^{j-1}}}\right)^{\mu(m/d)} .
\]
Set \(x_i=2^{r^i-1}-1\). Both adjacent nodes lie in \(r\mathbb Z_r\) and \(x_j-x_{j-1}\equiv\lambda r^{h+j-1}\bmod r^{h+j}\). For \(v=2^s d\), the log of its quotient is the difference of \(G_v(X)=\log((1+2^v(1+X)^v)/(1+2^v))\) at these nodes, and its divided difference is \(G_v'(0)=v2^v/(1+2^v)\bmod r\). For example, the coefficient of \(X^\ell\) in this log has valuation at least \(-\lfloor\log_r\ell\rfloor\), and for \(\ell\ge2\) the divided difference of \(X^\ell\) contributes a factor of \(r^{\ell-1}\). Thus the normalization is integral and
\[
 S_w=\lambda c_w,\qquad
 c_w=\frac12\sum_{d\mid m}\mu(m/d)\frac{(2^s d)2^{2^s d}}{1+2^{2^s d}}
       \pmod r .
\]

Put \(F_w=2^w+1\) and \(B_w=2F_wc_w\in\mathbb Z\), since the denominators of the terms divide \(F_w\). In particular \(|B_w|\le F_w\sigma(w)\). Let \(V_w\) be the product of the full prime powers in \(F_w\) at primes of exact order \(2w\). If \(p\mid V_w\), then \(p>2w\), and \(p\) is absent from all denominators with smaller divisor index. Modulo \(p\) the only surviving term in \(B_w\) is \(w2^w\), a unit. Hence \(V_w\) divides the reduced denominator of \(c_w\); these products for distinct \(w\) are pairwise coprime.

By the cyclotomic product, \(\log\Phi_{2w}(2)=\varphi(2w)\log2+O(1)\). LTE and Möbius inversion show that an imprimitive odd prime in \(\Phi_N(2)\) occurs only when \(N=\operatorname{ord}_p(2)p^a\), \(a\ge1\), and then to exponent one. It follows that \(\log V_w=\varphi(2w)\log2+O(1+\log w)\). Also \(\sum_{w\le L}\varphi(2w)\sim4L^2/\pi^2\), from the ordinary and odd-only totient sums.

## Ruling out uniformly small errors

If \(D=0\) and the template is zero, use \(c_1=1/3\) as reference: \(2F_w\langle S_w\rangle_r\equiv3B_w\langle S_1\rangle_r\bmod r\). Were all errors smaller than \(r/(C2^L L(1+\log L))\), with \(C\) a large absolute constant, these congruences would lift to exact integer equalities. Every \(V_w\), \(w\ge2\), would divide the same nonzero integer \(\langle S_1\rangle_r\). For \(L=(\pi/(2\sqrt{\log2})+o(1))\sqrt{\log r}\) with sufficiently slow positive margin their product exceeds \(r\), a contradiction.

For general fixed \(D\), subtract the Lagrange interpolant at the first \(D+1\) indices, using a fixed common denominator to make the transformed errors integral. This eliminates the template from the congruence. The transformed coefficients retain \(V_w\) in their reduced denominators for sufficiently large \(w\): anchor terms are \(p\)-integral at each primitive \(p>2w\), and the fixed denominator-clearing factor is a unit at those primes. Use any fixed subsequent reference coefficient with a primitive denominator. Cross-multiplication between it and each other transformed coefficient costs only \(2^L L^{O_D(1)}\) in height, so all errors smaller than \(r/(C_D2^L L^{C_D})\) would again lift the proportionality congruences to exact equalities. Apart from fixed factors, the \(V_w\)'s would divide the single reference error. The same product contradiction proves the bound with unchanged leading constant.

One also obtains a weighted form. For \(L=C\sqrt{\log r}\) let \(S\) consist of the indices with errors at most \(r/(C_D2^{(D+3)L} L^{C_D})\). If there are more than \(O_D(1)\) such indices, use the first \(D+1\) among them as interpolation anchors and a subsequent reference \(w_0\) with a primitive denominator, discarding the bounded small exceptions first. Clear all anchor denominators and interpolation denominators. For later \(w\), primes of \(V_w\) are larger than anchor differences and cannot divide any earlier seed; they remain in the transformed denominator. Cross-multiplication costs at most \(2^{(D+3)L}L^{O_D(1)}\), since only the anchor factors and the two compared seed denominators enter. Thus all later \(V_w\) divide the same nonzero reference error, of size \(<r\). Allowing \(O_D(1)\) omitted indices gives
\[
 \sum_{w\in S}\varphi(2w)\log2\ \le\ \log r+O_D(L\log L).
\]

## Actual factor implication and its limit

Write \(U_w=W_w O_w\), with \(W_w\) including every repeated factor with its full exponent and \(O_w\) comprising the exponent-one factors. Normalize the repeated contribution by \(A_w=(\log_r W_w)/(2r^j)\bmod r^h\), which is always integral. If no exponent-one factor \(q\) of \(U_w\) satisfies \(j\le v_r(q-1)<h+j\), then \(A_w=r^{h-1}S_w\bmod r^h\). This uses the \(r^j\) normalization; the two partial products need not be individually divisible in log by \(r^{h+j-1}\).

Consequently an approximation of the repeated contributions by the template \(r^{h-1}P(w)\), within \(r^{h-1}\) times either of the preceding error thresholds, forces a genuine shallow exponent-one companion in the layers violating the corresponding digit band. For the weighted result the share by \(\varphi(2w)\) is at least \(1-\pi^2/(4C^2\log2)+o(1)\) when positive. If \(r\) is ordinary this means \(v_r(q-1)=j\). It does not exclude distinct actual repeated primes in every layer: without a restriction on their aggregate residues they may supply the large digits themselves.
