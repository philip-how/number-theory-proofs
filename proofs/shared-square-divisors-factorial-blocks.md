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
