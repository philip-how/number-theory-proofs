# A pointwise bound on the square part of shifted prime powers

*Research note, 16 December 2026. AI-assisted derivation; no priority claim. This is a bound on large square divisors, not a proof of squarefree infinitude.*

Let \(c\) be a fixed nonzero integer. Write \(2^n+c=D y^2\) with \(D\) positive squarefree, for sufficiently large \(n\). Then unconditionally
\[
 n\,2^{\omega(D)}\ll_c \sqrt D\log(2D).
 \tag{1}
\]
In particular \(D\gg_c n^2/(\log n)^2\), and every square divisor \(b^2\mid 2^n+c\) satisfies
\[
 b\ll_c 2^{n/2}\frac{\log n}{n}.
\]
We use \(D\) for the **parity kernel**, the product of primes of odd valuation, not the radical. The proof uses linear forms in logarithms and a quadratic field chosen from \(D\). The same kernel bound (1) holds for \(q^n+c\), uniformly over all primes \(q\), as explained below.

## The quadratic field and its small logarithm

Factor out \(2^{v_2(c)}\) first if \(c\) is even. Replacing \(n\) by \(n-v_2(c)\) and the shift by its odd part changes the resulting parity kernel by at most a factor of two and \(\omega(D)\) by at most one. Thus assume \(c=\sigma c_0w^2\), with \(\sigma=\pm1\), \(c_0>0\) odd squarefree, and \(w>0\) odd.

We have \((D,c_0)=1\); for \(n\ge3\), \(D\equiv \sigma c_0\pmod8\). Except for the finite exceptional case \(\sigma=c_0=D=1\), let
\[
 K=\mathbb Q(\sqrt{\sigma c_0D}),\qquad
 \gamma=(c_0w+y\sqrt{\sigma c_0D})/2.
\]
The exception gives \((y-w)(y+w)=2^n\): both factors are powers of two with fixed difference \(2w\), which bounds \(n\). The discriminant of \(K\) is \(\sigma c_0D\equiv1\pmod8\), so 2 splits as \(\mathfrak p\overline{\mathfrak p}\). The norm of \(\gamma\) is \(-\sigma c_0 2^{n-2}\), and its trace is odd. Thus only one of the dyadic prime ideals divides \(\gamma\); choose it to be \(\mathfrak p\). The primes dividing \(c_0\) are ramified and occur to the same valuation in \(\gamma\) and \(\bar\gamma\). Consequently
\[
 \eta=-\gamma/\bar\gamma,\qquad
 (\eta)=\mathfrak p^{\,n-2}\overline{\mathfrak p}^{-(n-2)},
 \qquad
 0<|\eta-1|\ll_c 2^{-n/2}.
 \tag{2}
\]
The smallness follows by subtracting 1 and using the fixed trace. The norm of \(\eta\) is one.

Put \(t=\mathrm{ord}_{\mathrm{Cl}(K)}[\mathfrak p]\). If \(\mathfrak p^t=(\beta)\), then \(\beta/\bar\beta\) is a norm-one \(S\)-unit at the two dyadic primes with \(v_{\mathfrak p}=t\). Its square is totally positive when \(K\) is real.

## Positive shifts: reduce the logarithm lattice

For real \(K\), the totally positive norm-one \(S\)-units at the two primes above 2 map by
\[
 \alpha\longmapsto(\log\alpha,\;v_{\mathfrak p}(\alpha)\log2)
\]
to a rank-two lattice. It contains the square of a unit of regulator \(R_K\) and \((\beta/\bar\beta)^2\), so its covolume \(\Delta\) is \(O(tR_K)\). The logarithmic height satisfies \(2h(\alpha)=|\log\alpha|+|v_{\mathfrak p}(\alpha)|\log2\), hence is comparable to the length of the vector. The heights of nonidentity lattice elements are bounded below absolutely by the valuation step or the least possible trace of a nontrivial totally positive quadratic unit.

Take a Gauss-reduced basis with elements \(\alpha_1,\alpha_2\) and heights \(h_1,h_2\). Its lengths have product \(\asymp\Delta\), and its angle is bounded away from \(0\) and \(\pi\). Writing \(\eta=\alpha_1^u\alpha_2^v\), equation (2) therefore gives
\[
 h_1h_2\asymp\Delta,\qquad |u|\ll n/h_1,\qquad |v|\ll n/h_2.
\]
The elements are multiplicatively independent. Replace either by its inverse to make its real logarithm positive, adjusting the coefficient signs. When both coefficients are nonzero with opposite signs, use [Laurent, Corollary 2, p. 328](https://www.impan.pl/shop/publication/transaction/download/product/82485). Its height-normalized parameter is
\[
 \frac{|u|}{2\log A_2}+\frac{|v|}{2\log A_1}\ll n/\Delta,\qquad
 \log A_i=\max(h_i,|\log\alpha_i|/2,1/2)\asymp h_i.
\]
Together with \(0<\log\eta\ll_c 2^{-n/2}\) this gives
\[
 n\ll_c \Delta(1+\log^+(n/\Delta))^2
\]
and hence \(n\ll_c\Delta\), since \(x/(1+\log x)^2\) tends to infinity. If only one coefficient is nonzero or the nonzero coefficients have the same sign, the absolute logarithm is at least one positive basis logarithm. Elementary degree-two height separation gives \(|\log\alpha_i|\ge \exp(-O(h_i+1))\), also sufficient for \(n\ll_c\Delta\) because \(h_i\ll\Delta\). Thus \(n\ll_c tR_K\).

## Negative shifts: a unit-circle logarithm

For imaginary \(K\), the norm-one \(S\)-units modulo roots of unity form a cyclic group. Write \(a\) for the positive generator of their \(v_{\mathfrak p}\)-values, so \(a\le t\), and choose a generator \(\theta\) modulo roots of unity with this valuation. Then \(h(\theta)=a\log 2/2\), because the two archimedean absolute values are 1. If \(w_K\le6\) is the number of roots of unity of \(K\), equation (2) gives
\[
 \eta^{w_K}=\theta^{\,w_K(n-2)/a}, \qquad
 0<|\eta^{w_K}-1|\ll_c 2^{-n/2}.
\]
The logarithm estimate for one algebraic number on the unit circle and \(2\pi i\) is the [Laurent–Mignotte–Nesterenko bound in Voutier, Lemma 2 and proof of Lemma 3(ii)](https://www.numdam.org/item/JTNB_1996__8_2_251_0.pdf#page=7): in fixed degree two it gives \(\log|\theta^k-1|\ge-O((h(\theta)+1)(1+\log(2+k))^2)\) for a nontorsion \(\theta\). Applying it here gives \(n\ll_c a(1+\log^+(n/a))^2\), hence \(n\ll_c a\le t\).

## From the ideal order to the kernel

Writing \(h_K\) for the class number, \(t\le 2h_K/|\mathrm{Cl}(K)/\mathrm{Cl}(K)^2|\), since the cyclic subgroup generated by the dyadic ideal has image of size at most two in this quotient. Quadratic genus theory gives \(|\mathrm{Cl}/\mathrm{Cl}^2|\gg_c 2^{\omega(D)}\); for a real quadratic field pass from the narrow to the ordinary group, which can lose a factor of at most two. The real and imaginary class number formulas now give, with the real regulator factor used only in the real case,
\[
 n\,2^{\omega(D)}\ll_c \sqrt D\,L(1,\chi_K)
                 \ll_c\sqrt D\log(2D).
\]
The last inequality follows by character periodicity and partial summation. Inverting \(\sqrt D/\log(2D)\gg_c n\) and using \(b^2\le y^2=(2^n+c)/D\) proves the stated bounds. These arguments do not exclude a square divisor well below the square-root scale.

## Uniformity in the prime base

The same proof works for \(q^n+c\) for any odd prime \(q\nmid c\), with constants in (1) independent of \(q\). Here \(c=\sigma c_0w^2\) need not be odd, and use \(\gamma=c_0w+y\sqrt{\sigma c_0D}\) without the denominator 2. Its norm is \(-\sigma c_0 q^n\). At a prime dividing \(c_0\), the radical term has lower valuation than \(c_0w\), so both conjugates have equal valuation there; these primes cancel in \(-\gamma/\bar\gamma\). Modulo \(q\) the relation \(\sigma c_0D y^2\equiv (c_0w)^2\) shows that \(q\) splits in \(K\); the trace is prime to \(q\), so only one split prime divides \(\gamma\). Thus (2) has dyadic primes replaced by primes above \(q\), exponent \(n\) in the ideal, and upper bound \(O_c(q^{-n/2})\) for \(|\eta-1|\). If \(\sigma=c_0=D=1\), the factors \(y-w,y+w\) are powers of \(q\) differing by \(2w\), and \(q\nmid2w\) forces one to be 1, allowing only bounded \(q^n\).

In the real case use the valuation coordinate \(v_{\mathfrak p}(\alpha)\log q\); now \(\Delta\ll tR_K\log q\) and the length of the \(\eta\) vector is \(O_c(n\log q)\). The argument gives \(n\log q\ll_c\Delta\), so the \(\log q\) factors cancel. In the imaginary case the generator has height \(a\log q/2\) and the estimate similarly gives \(n\log q\ll_c a\log q\). The discriminant is still \(\asymp_c D\), and the genus argument is unchanged. Finally, primes \(q\mid c\) are a fixed finite set: extract \(q^{v_q(c)}\), change the fixed shift and subtract \(v_q(c)\) from \(n\); the parity kernel changes by at most this fixed prime. This proves the uniform claim. In particular every square divisor \(b^2\mid q^n+c\) has \(b\ll_c q^{n/2}(\log n)/n\).
