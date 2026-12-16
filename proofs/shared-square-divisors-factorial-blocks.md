# Prime-square divisors shared by nearby shifted factorials

*AI-assisted local bounds toward [Erdős #1102](https://www.erdosproblems.com/1102). These bounds do not apply to a square divisor that occurs in only one row.*

Fix a nonzero integer \(c\). Write \(P_h(x)=\prod_{i=1}^h(x+i)\). If \(n\) is large and a prime \(p>n\) divides two terms \(m!+c\) in the block \(n\le m\le n+H\), then \(p\) exceeds both hit indices: otherwise \(p\mid c\). More generally, if \(p^r\) divides both terms with indices \(m,m+h\), then
\[
 p^r\mid P_h(m)-1 .
\]
Indeed \(p\nmid c\), so subtract the two factorial congruences and cancel \(c\).

## 1. A growing block with no triple hit

There is an absolute \(\kappa>0\) such that, for all sufficiently large \(n\), no prime \(p>n\) divides three terms of the block when \(H^2\log(2H)\le\kappa\log n\). This assertion is elementary and does not use abc.

If the three hits have consecutive gaps \(h,k\), neither gap is one: at such a gap the marker is \(P_1(m)-1=m\), which cannot vanish modulo \(p>m\). For \(h,k\ge2\), a triple hit forces \(p\) to divide
\[
 R_{h,k}=\operatorname{Res}_x(P_h(x)-1,\ P_k(x+h)-1).
\]
This integer is not zero. When \(h,k\ge3\), a root of \(P_h(z)=1\) must have \(\Re z>-h-1/2\), since on the other half-plane the product of factor magnitudes is at least \(\prod_{j=1}^h(j-1/2)>1\). A root of \(P_k(z+h)=1\) must have \(\Re z<-h-1/2\) by the opposite estimate. When \(h=2\), \(z+2=(1\pm\sqrt5)/2\) at a root of the first marker. At the positive choice all products \(P_k\) exceed \(1\); at the negative choice \(P_1,P_2<1<P_3\) and the products then increase, so no positive integer \(k\) gives \(1\). When \(k=2\), reflection \(x\mapsto-x-h-k-1\) reduces to the initial-gap-two calculation, with target \((-1)^h\) for the other product. The products at both displayed arguments are positive, so target \(-1\) is also impossible.

The Sylvester determinant has \(h+k\) rows and each row norm is at most \(\exp(O(H\log(2H)))\), using the coefficient bounds for the rising products. Hence \(\log|R_{h,k}|\ll H^2\log(2H)\). For small enough \(\kappa\), this is less than \(\log n\), excluding \(p>n\).

## 2. At most one square prime shared in a fixed block

Now fix \(H\). For all sufficiently large \(n\), there is at most one prime \(p>n\) whose square divides two terms in that entire block, and no prime \(p>n\) whose cube divides two terms. Any shared square prime is \(O_{H,\varepsilon}(n^{1+\varepsilon})\) for each \(\varepsilon>0\).

To prove this, all the markers \(P_h(x+i)-1\), \(0\le i<i+h\le H\), are separable over \(\mathbb Q\). For \(h\ge5\), between successive integer roots of \(P_h\) there is one critical point by Rolle's theorem. At the interval midpoint the magnitude is \(\prod_{j=1}^{s}(j-1/2)\prod_{j=1}^{h-s}(j-1/2)\); its minimum occurs at a balanced split, at least \(45/32\) for \(h\ge5\). Thus any positive critical value exceeds \(1\), and a negative one does not equal \(1\). For \(h=1,2,3\) this follows directly from the linear, quadratic, and centered cubic \(x^3-x\), respectively. For \(h=4\) the centered polynomial is \((x^2-9/4)(x^2-1/4)\), with critical values \(9/16,-1\), again not \(1\).

Let \(F(x)\) be the product of the distinct monic irreducible factors of those markers (if there are none the statement is vacuous). Every marker divides \(F\) in \(\mathbb Z[x]\). By [Granville, Corollary 1](https://dms.umontreal.ca/~andrew/PDF/polysq3.pdf), rational abc gives \(\operatorname{rad}(|F(n)|)\gg_{H,\varepsilon}n^{\deg F-1-\varepsilon}\); use the [independently verified rational abc input](https://math.mit.edu/~drew/abc/). Therefore
\[
 |F(n)|/\operatorname{rad}(|F(n)|)\ll_{H,\varepsilon}n^{1+\varepsilon}.
\]
The quotient contains \(p^{r-1}\) whenever \(p^r\) divides two factorial rows. With fixed \(\varepsilon<1\), two distinct squares with \(p>n\), or one cube with \(p>n\), would cost at least \(n^2\) in that quotient.

## 3. No shared square for almost all starting positions

In fact, for fixed \(H\), a natural-density-one set of starting positions has **no** prime \(p>n\) whose square divides two terms. It suffices to count \(n\) with \(p^2\mid F(n)\) for some \(p>n\). Choose an integer \(L\) larger than the absolute difference between any two roots of \(F\). For any fixed positive multiple \(h\) of \(L\), \(F(x),F(x+h)\) are coprime, and their product is separable. If both \(n\) and \(n+h\) are bad, their large square primes are distinct for large \(n\) because a shared prime would divide the fixed nonzero resultant of the two polynomials. Applying the same radical bound to \(F(x)F(x+h)\) then gives a quotient \(\ll_{H,h,\varepsilon}n^{1+\varepsilon}\) containing both primes, a contradiction. Thus inside each residue class modulo \(L\), sufficiently late bad positions are separated by more than any prescribed fixed number of steps. Their density is zero.

A diagonal argument also yields some unbounded block length \(H(n)\) for which the last conclusion persists on a set of density one: increase \(H\) arbitrarily slowly using the fixed-\(H\) density bounds for \(1,2,\ldots\). No specific rate is asserted. None of the arguments rules out a different square prime for each factorial row.

## 4. A uniform bound on repeated contacts at one prime

For any prime \(p\), integer \(e\ge2\), and interval of length \(H\) inside \(1\le n<p\), let \(L\) count the rows where \(p^e\) divides at least one of \(n!+1,n!-1\). The same bound holds for a single fixed nonzero shift \(c\) if \(p\nmid c\). If \(B_e(p)>0\) is the unique real solution of
\[
 \frac{B_e(p)^2}{4}\log\bigl(B_e(p)+2\bigr)=e\log p,
\]
then \(L\le 2+2H/B_e(p)\). For fixed \(e\) and large \(p\) this is
\[
 L\le 2+\left(\frac1{\sqrt{2e}}+o(1)\right)
 H\sqrt{\frac{\log\log p}{\log p}}.
\]
This is a bound on multiplicity for **one** prime, not on the number of rows with any square divisor.

To prove it, attach a sign to each hit and take three consecutive hit indices \(m,m+h,m+h+k\). The transfer polynomials are \(A(T)=P_h(T)-s\) and \(B(T)=P_k(T+h)-t\), with \(s,t\in\{1,-1\}\) (both \(1\) for a single shift). Both vanish at \(m\bmod p^e\) by cancellation. Neither gap is one: rival signs would require \(m+2\equiv0\bmod p^e\), and equal signs \(m\equiv0\bmod p^e\); the relevant indices are strictly below \(p\). This applies at either gap.

The polynomials are coprime. For \(h,k\ge2\), every \(P_j\pm1\) is irreducible except \(P_4+1=(T^2+5T+5)^2\), by the [unit-numerator argument](factorial-transfer-separability-and-shared-powers.md#eventual-irreducibility-and-denominator-constraints). In every case the mean of the roots of each monic irreducible factor, counted with multiplicity, is the center of the corresponding consecutive block of integer roots of \(P_j\). For an irreducible transfer this follows from the coefficient of \(T^{j-1}\); for the exceptional quadratic it is \(-5/2\). After the translation by \(h\) the two centers are distinct. A common irreducible factor would have both means.

Every complex root of \(A\) is within distance \(1\) of some \(-i\), \(1\le i\le h\), because the product of all its distances to those points is \(1\). Its distance to any of \(-h-1,\ldots,-h-k\) is then at most \(h+k+1\). The nonzero resultant satisfies
\[
 p^e\mid\operatorname{Res}(A,B),\qquad
 |\operatorname{Res}(A,B)|
 \le \bigl((h+k+1)^k+1\bigr)^h
 \le (h+k+2)^{hk}.
\]
The divisibility follows by evaluating the integral resultant identity at \(m\); the upper bound follows by multiplying the values of \(B\) over the roots of \(A\). Consequently every consecutive triple spans \(b=h+k\) with \(e\log p\le (b^2/4)\log(b+2)\). If \(L\ge3\), there are \(L-2\) such spans and their sum is at most \(2H\), since each gap enters at most twice. This proves the bound. For same-sign collisions the proof also works at exponent \(e=1\), where gap one cannot occur.
