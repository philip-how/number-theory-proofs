# A conservative explicit constant for Stewart's real Lehmer-pair bound

This appendix uses the [real Lehmer proof](real-lehmer-simple-primitive-primes.md) and the stated spectral inequality in the December 14 Erdős–Mollin–Walsh preprint. Put \(L_0=10^{20}\). For all real Lehmer pairs and all integers \(m>2\),
\[
 P\!\bigl(\Phi_m(\alpha,\beta)\bigr)> e^{-2L_0}\varphi(m)^2.
\]
For \(L=\log m\ge L_0\), there is a simple primitive prime \(q>0.005\,\varphi(m)^2h\), \(h=\log\max(|\alpha|,|\beta|)\), in the positive-ratio normalization. For a negative ratio use the order sign-change at the end, allowing a bounded factor in the all-index threshold.

## Spectral constants

Work first with a positive primitive norm-one ratio in the normalization of the real-pair proof. Then \(h\ge1/3\), \(Q\le e^{2h}\), and \(|\Delta_L|\le16e^{4h}\). For any allowed split \(m=dn\), fix the degree-12 cover for a primitive \(d\)-th root. The base is \(F=\mathbb Q(\sqrt3)\), with \(2D_F=\log12<3\); the ambient degree \(k_E=[E:F]\) is at most \(144d\). Thus \(\log(k_E/2)<5+\log d\). The frame is exactly isotropic and \(2h_{\rm sp}\le nh/6+\log2\).

Use \(a=Q_2=1-\sqrt{5/8}\in(0.2,0.21)\), \(b=2-a\), and \(R=1/a-1/b<5\). The frequency term \(B=\log(b/a)<3\), and \(\Theta=10\) is certainly an admissible upper bound for this fixed interval: the EMW function \(\psi(b/a)\) is less than 2 by its displayed formula, using \(8<b/a<10\), Euler's constant nonnegative, \(\log(8/7)<0.14\), and \(\log9<3\). Hence the spectral constant for one cover costs at most \(\log d+51\) aside from height and local errors.

The uniform inactive-jet defect from the real proof is at most \(1+2v_p(2)+v_p(12d)\), with support \(p\mid 12dQ\Delta_L\). The logarithmic weighted aggregate is at most
\[
 \log(12dQ|\Delta_L|)+2\log2+\log(12d)
 <6h+2\log d+10.
\]
Hence the active quantity \(W\) satisfies
\[
 Q_2W\le nh/6+6h+3\log d+65.
\]
Indeed, if \(nh\ge24\) and \(W\ge nh/2\), the wedge criterion has \(\rho\ge nh/6-\log2>R/2\). If \(W<nh/2\) use \(Q_2<0.21\). If \(nh<24\) use \(W\le h(1-\xi\gamma^n)\le nh+\log2\), so \(Q_2W<6\). This accounts for the small-powered exponent range without hidden constants.

Average over the primitive roots as in the real Lehmer audit. To restore discarded q=2,3 repeated mass, the fixed LTE exponents 12 and 72 give at most \(168h+4\log2+2\log(nd)\), allowing a factor two between a single quadratic local valuation and the global weighted height. For \(d=1,2\) the additional ramified primes \(q\ge5\) cost at most \(2h+\log2+\log n\) by the height of \(\gamma^2-1\). For \(d\ge3\), the remaining bad primes are noncontributors or occur exactly once. A deliberately generous repeated-budget bound is therefore
\[
 Q_2\log U_2\!\bigl(\Phi_d(\alpha^n,\beta^n)\bigr)
 \le \varphi(d)\bigl(nh/6+200h+10\log(2d)+100\bigr)
       +4\log(nd).
\]

## Explicit size at the top order

Let \(L=\log m\ge L_0/2\). If some \(p^{e-1}\ge L^2\), take \(n=p^{e-1}\), so \(n\varphi(d)=\varphi(m)\). Otherwise if the largest p is at least \(L^2\), take \(n=p\). Otherwise every \(p^e\le L^4\), giving at least \(L/(4\log L)\) distinct prime factors. More than two then exceed \(L^{3/4}\), since even the number of integers at most \(L^{3/4}\) is at most \(L^{3/4}\). Take n the product of two such primes. In all cases \(n\ge L^{3/2}\) and
\[
 1\le n\varphi(d)/\varphi(m)\le1+8L^{-3/4}.
\]
Only a prime power or two distinct large primes are used, as required by the exact-frame argument. The relative additive error in the last displayed spectral budget before dividing by \(Q_2\) is at most
\[
 \frac{62}{\sqrt L}+\frac{12L}{\varphi(m)}
\]
using \(h\ge1/3\), \(\log d\le L\), and \(\varphi(d)/\varphi(m)\le2/n\).

Elementary \(\varphi(m)\ge\sqrt{m/2}\) follows factorwise, with only \(2^1\) costing \(1/\sqrt2\). Also \(\tau(m)\le 4\cdot10^5 m^{1/3}\): for \(p\ge11\), \(a+1\le 2^a\le p^{a/3}\); for each of \(2,3,5,7\) bound the residual factor by \(\sum_{a\ge0}(a+1)p^{-a/3}<25\). Thus the Möbius magnitude error \(\tau(m)h\) and the top imprimitive logarithmic mass (bounded by \(200h+4L+10\) from the same elementary LTE estimates) are each far below \(0.001\varphi(m)h\). Since \(Q_2>0.2\), division through proves that the simple primitive mass exceeds \(0.15\varphi(m)h\); even the weakened main coefficient \(1-1/(6\cdot0.2)=1/6\) suffices.

Upon taking powers of a primitive norm-one ratio, apply this result at every factor order \(j\ge m\) and sum degrees, excluding primes that divide the common power exponent \(u\) at cost at most \(\log u\). Relative to \(u\varphi(m)h_0\) this is at most \(3/\varphi(m)\), by \(h_0\ge1/3\). The simple primitive mass therefore still exceeds \(0.1\varphi(m)h\).

## Explicit prime threshold and sign

The further elementary inequality \(\varphi(m)\ge m^{0.9}/16\ge m^{0.89}\) holds here. For \(p\ge11\) use \(-\log(1-1/p)\le 1/(p-1)\le0.1\log p\), and the four smaller-prime factors cost at most 16. Let \(T=0.005\varphi(m)^2h\). Then \(T/m\ge0.005m^{0.78}/3\) and \(\log T/\log(T/m)<2.3\). The sum of \(\log q\) for primes \(q\le T\) in the two possible order classes \(1,-1\bmod m\) is at most
\[
 \frac{4T\log T}{\varphi(m)\log(T/m)}
 <0.046\varphi(m)h
\]
by Brun–Titchmarsh. This is below the simple mass. The sign change when the original ratio is negative sends m to \(m,2m,\) or \(m/2\), with unchanged \(\varphi\) and h, and hence at \(\log m\ge L_0\) the positive-ratio argument above still has \(\log m'\ge L_0/2\), with the same prime threshold and exact original order outside two.

For \(\log m<L_0\), one has \(e^{-2L_0}\varphi(m)^2<1\). For a real pair and \(m>2\), factors pair with their conjugates, and each paired product \( |\alpha-\xi\beta|^2>(|\alpha|-|\beta|)^2\ge1\) after the sign normalization, so the cyclotomic value is an integer greater than one. This covers every small m. The constant is intentionally not optimized.
