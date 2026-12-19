# Triple contacts improve the factorial endpoint band

*AI-assisted partial result, 19 December 2026. This excludes a small range of possible witnesses. It does not prove squarefree infinitude for any fixed shift or solve Erdős #1102.*

Fix a nonzero integer \(c\); take odd rows for \(c=1\), even rows for \(c=-1\), and either fixed parity otherwise. Define \(G_*(x)\) by
\[
 F(G_*(x))=\frac{x}{2}(\log x-1),\qquad
 F(S)=\frac14S^2(\log S-\tfrac32),
\]
using the large root. Fix \(0<\gamma<1\) and \(d\ge0\). For each \(X\), test an integer power \(e_X\ge1\) satisfying \(e_X\ge2dX^{1/4}\). Put
\[
 w(t)=(d^3+6t)^{1/3},\qquad y(t)=\frac{w(t)^2-d^2}{2},\qquad
 t_1=\frac{(d^2+2)^{3/2}-d^3}{6}.
\]
For any fixed positive continuous choice of \(\eta(t)\) on \(0<t\le t_1\) that is bounded above, the gain
\[
 \Delta=
 \int_0^{t_1}\frac{\eta(t)}{2+\eta(t)}
 \left[y(t)-\frac{((1+\eta(t))^2w(t)^2-d^2)^2}{2(1-\gamma)}\right]_+\,dt
 \tag{1}
\]
is valid in the following sense. With
\[
 D(d)=\frac{(d^2+2)^{5/2}-d^5-5d^3}{30},
\]
for each fixed \(0\le\kappa<2(D(d)+\Delta)\) every sufficiently large \(X\) has at least
\[
 \left(\gamma^{3/4}(D(d)+\Delta-\kappa/2)-o(1)\right) X^{3/4}\log X
\]
rows of the chosen parity \(n\le X\) with no prime
\(n<p\le n+G_*(n)+\kappa n^{1/4}\log n\) satisfying \(p^{e_X}\mid n!+c\). In (1), \(\eta(t)=y(t)/(10w(t)^2)\) gives a strictly positive gain for every fixed \(d\): on sufficiently small positive \(t\) the subtracted term is \(O_\gamma(y(t)^2)\). For \(d=0\), which includes both ordinary prime and square witnesses, take \(\eta=1/10\). Then
\[
 \Delta=\frac{\eta}{2+\eta}\frac{(1-\gamma)^{5/2}}{70(1+\eta)^{10}}.
\]
For instance \(\gamma=1/10\) raises the allowed \(\kappa\) from \(0.3771236\ldots\) to \(0.3775266\ldots\). Taking fixed \(\gamma\) arbitrarily small allows any \(\kappa<0.3776481\ldots\) (with a corresponding smaller row-count coefficient). This is an arithmetic improvement over the sharp [one-block pair relaxation](factorial-endpoint-occupancy-sharpness-model.md).

## 1. Triple contacts have a uniform arithmetic budget

For a witness \(p\) at a row \(n\), set \(s=p-1-n\). Wilson's theorem gives \(p\mid c\,s!-(-1)^s\). If \(p\) contacts three same-parity complements \(s,s+2a,s+2a+2b\), it follows, by cancellation at this large prime, that \(s\bmod p\) is a common root of the two monic polynomials
\[
 P_a(Z)=\prod_{i=1}^{2a}(Z+i)-1,\qquad
 Q_{a,b}(Z)=\prod_{i=2a+1}^{2a+2b}(Z+i)-1.
\]
Their resultant \(R_{a,b}\) is nonzero for all positive integers \(a,b\). In fact, the roots of a product of \(m\) consecutive linear factors minus one have real parts in the real interval of the integer centers enlarged outward by strictly less than \(1/4\) on each side when \(m\ge4\): already the four nearest distances, at an outward distance \(1/4\), multiply to more than one. When \(m=2\), use strictly less than \(3/4\), since \((3/4)(7/4)>1\). Thus the two intervals are disjoint unless both lengths are two. For that case, subtracting the two products gives the only possible common point \(Z=-5/2\), at which both products are \(3/4\).

Every root of \(P_a\) is within distance one of one of its integer centers, by the product equation. The product formula for the resultant gives
\[
 |R_{a,b}|\le (2a+2b+2)^{4ab}.
\]
For monic integer polynomials the dimension of the Sylvester matrix's kernel modulo \(p\) is the degree of their gcd modulo \(p\). Integer row operations lifted from elimination modulo \(p\) make that many rows divisible by \(p\), giving the corresponding lower bound on \(v_p(R_{a,b})\). See also [Gómez, Gutiérrez, Ibeas and Sevilla](https://personales.unican.es/gomezd/Articles/Ibeas/GomezGutierrezSevilla2009.pdf). In our application \(a,b=O(X^{1/4})\), \(p\asymp_\gamma X\), and \(0\le s=O(\sqrt X)<p\). Therefore for each \(a,b\) the total number of possible pairs \((p,s)\) across this whole endpoint interval is at most
\[
 \sum_{p\asymp_\gamma X} v_p(R_{a,b})\le (1+o(1))ab .
 \tag{2}
\]
The last estimate follows from the resultant height and does not require any distribution of its prime factors. The uniform \(o(1)\) may depend on fixed \(\gamma,d\).

## 2. An occupancy deficit forces triples

Use the aperture and same-parity buckets from the [endpoint budget](factorial-endpoint-averaged-prime-aperture.md), with endpoint \(Y\) in \([\gamma X,X]\), and write \(L_Y=Y^{1/4}\), \(H_Y=L_Y\log Y\). The bucket coordinate is \(j=(S(Y)-s)/2\), where \(S(Y)\) is the largest integer of the chosen parity at most \(G(Y)-1\) and \(G=G_*+\kappa H\). Work in blocks of length \(B\sim H_Y/\sqrt{\log X}\) with right edge \(J\) and \(t=J/H_Y\). Let \(M\) count primes in the aperture through \(J\), and choose one actual witness per bad row. Write \(I\) for the number of such incidences in the block. Use \(W=\lfloor w(t)L_Y\rfloor\) and the \(B+W-1\) sliding box positions (padding outside the block with zeros), and let \(Z_0\) be the number of available prime-box positions with occupancy zero.

The quadratic estimate from the [integer-box proof](factorial-integer-occupancy-endpoint-aperture.md) gives
\[
 I+\frac{Z_0}{W}\le
 U:=\frac{M(B+W-1)}{W}
       +\frac{BW^2}{2}\bigl(b(d/w)+o(1)\bigr),
 \quad
 b(z)= \frac13-z^2+\frac23z^3 \quad(0\le z\le1).
 \tag{3}
\]
Indeed the convexity remainder \((z-1)(z-2)\) contributes at least two at every empty box, and the overlap cap is \((1+o(1))v\) for a pair at gap \(v\), zero for \(2v\le e_X\). The latter uses the physical transfer product, which is strictly below \(p^{2v}\). Since \(e_X/2\ge dL_Y\), the truncation at \(dL_Y\) in (3) is valid.

Call a consecutive triple for one prime short if its two bucket gaps are both at most \((1+\eta)W\). Write \(T\) for their number in a block. Each gap larger than \((1+\eta)W\) makes at least \(\eta W\) empty boxes for that prime. These boxes are disjoint as the internal gaps vary. Each long gap disqualifies at most two otherwise consecutive triples, and each prime loses at most two incidences at its ends. Hence
\[
 T\ge I-2M-\frac{2Z_0}{\eta W},\qquad
 I \le U-\frac{\eta}{2+\eta}(U-T-2M).
 \tag{4}
\]
Both this last bound and \(I\le U\) hold. In particular, (4) adds information to the integer box only when the arithmetic supply of triples is low.

## 3. Averaging on the full relative interval

All quantities are normalized at their own endpoint \(Y\). For a block ending at \(J=\lfloor tH_Y\rfloor+O(1)\), the aperture length in prime coordinates is \((2t+o(1))Y^{3/4}\log Y\); its right endpoint \(Y+S(Y)+1\) increases at least at speed one. A fixed prime \(p\) in any of these apertures has \(Y=p+O(X^{3/4}\log X)\), so the integral of \(M(Y)/Y^{3/4}\) over \(Y\) is at most the sum of \((2t+o(1))\log p\) over the primes in \([\gamma X-O(X^{3/4}\log X),X+O(X^{3/4}\log X)]\). Divide by \((1-\gamma)X\) and use the prime number theorem to obtain \(\mathbb E[M(Y)/Y^{3/4}]\le2t+o(1)\). The error is uniform on compact \(t\)-intervals away from zero. With the stated optimal \(w(t)\), (3) thus gives the integrated mean upper bound \(y(t)\,dt\) for \(U/(H_Y\sqrt Y)\). The block terms \(2M\) in (4) contribute \(o(1)\) after the same normalization and summation.

For any fixed complement \(s\) and any fixed \(t\)-interval \([u,v]\subset(0,t_1]\) the continuous normalized bucket coordinate is \(r_s(Y)=(G(Y)-1-s)/(2H_Y)\). In this range,
\[
 r_s'(Y)=\frac{1+o(1)}{2Y^{3/4}\log Y}.
\]
Its difference from the actual normalized coordinate is \(O(1/H_Y)\). Thus whenever this complement can occur in the blocks under consideration, the integral of \(dY/(H_Y\sqrt Y)\) over its possible endpoints is at most \(2(v-u)+o(1)\) if the blocks are within \([u,v]\). This applies to the smallest complement in a triple, counting each fixed \((p,s,a,b)\) at most once per endpoint. Denote \(\mathcal W=\max_{[u,v]}(1+\eta(t))w(t)\). Every eligible gap satisfies \(dX^{1/4}<a,b\le\mathcal W X^{1/4}\) by hard spacing and the definition of short. By (2) and \(\sum_{d X^{1/4}<a\le \mathcal W X^{1/4}} a=((\mathcal W^2-d^2)/2+o(1))X^{1/2}\), the averaged normalized short-triple supply over these blocks is at most
\[
 (v-u)\frac{(\mathcal W^2-d^2)^2}{2(1-\gamma)}+o(1).
 \tag{5}
\]
This is precisely the arithmetic input not present in the pair model.

Take a compact subinterval of \((0,t_1]\) and partition it into finitely many short intervals \([u,v]\). Within each, use disjoint blocks of normalized mesh \(1/\sqrt{\log X}\), omitting at most two partial boundary blocks. We can take constant \(\eta\) per interval and approximate a continuous choice uniformly there. On each interval use the better averaged bound from (3) and (4) with (5); first let \(X\) grow, then refine the finite partition. The resulting integral upper bound for averaged normalized incidences is \(\int y(t)\,dt-\Delta\) on that subinterval, with \(\Delta\) restricted there. Let its lower endpoint tend to zero. Each bucket has log capacity \((1+o(1))\sqrt Y\log Y\) and each charge through these top blocks weighs \((1+o(1))\log Y\). Consequently the mean log deficit from total capacity, in units \(Y^{3/4}(\log Y)^2\), is at least \(D(d)+\Delta-o(1)\); here \(\int_0^{t_1}(1-y(t))dt=D(d)\). Capacity minus total row log mass is \((\kappa/2+o(1))Y^{3/4}(\log Y)^2\) uniformly. Pick an endpoint achieving the average normalized deficit and divide by \(\log Y\), then use \(Y\ge\gamma X\). This proves the row bound.

At zero spacing the bracket in (1) is \(w^2/2-Cw^4\), with \(C=(1+\eta)^4/(2(1-\gamma))\). Its positive range is \(0<w<w_0=(1-\gamma)^{1/2}/(1+\eta)^2\). Since \(dt=w^2dw/2\), the integral of the bracket there is \(w_0^5/70\).

The argument improves the endpoint exclusion for an actual common witness, not just the efficiency of a smoothing stencil. Prime-power witnesses farther from the endpoint, including a lone large square, remain unbounded by it.
