# Endpoint and reflected-path tests for actual factorial square hits

*AI-assisted proof note. The restrictions below apply to specified offsets or paired and multiple contacts. They do not bound a solitary intermediate factorial square witness.*

## Wilson endpoint test

Fix a nonzero integer \(c\), an odd prime \(p\nmid c\), and \(s=p-1-n\ge0\). Put \(W_p=((p-1)!+1)/p\) and \(H_s=\sum_{1\le i\le s}i^{-1}\bmod p\). Reflecting the unused factors in Wilson's identity gives
\[
 n!s!\equiv(-1)^{s+1}[1+p(H_s-W_p)]\pmod{p^2}.
\]
Thus \(p^2\mid n!+c\) is equivalent to the tame condition \(p\mid(-1)^s c\,s!-1\) followed by the exact digit condition
\[
     W_p\equiv H_s-\frac{(-1)^s c\,s!-1}{p}\pmod p .
\]
When \(|c|s!+1<p\), the tame condition forces the exact equality \(c\,s!=(-1)^s\). For \(|c|\ge2\) all these offsets are eliminated; for \(c=1\) the only remaining one is \(s=0\), with \(W_p=0\bmod p\), and for \(c=-1\) it is \(s=1\), with \(W_p=1\bmod p\). This is an endpoint reduction to Wilson quotients, not a distribution estimate for either value.

## Two directed paths at tame level

Suppose \(n!\) is \(1\) or \(-1\) mod \(p\), and there are two other such hits at \(n+h\) and \(p-1-n+k\), where \(h,k\ge1\) and all rows are physical indices below \(p\). Reflection gives a third hit at \(n-k\). With
\[
 P_h(T)=\prod_{j=1}^h(T+j),\qquad B_k(T)=\prod_{j=0}^{k-1}(T-j),
\]
one obtains \(P_h(n)\equiv\epsilon\), \(B_k(n)\equiv\delta\bmod p\), for signs \(\epsilon,\delta\in\{\pm1\}\). The integer \({\rm Res}(P_h-\epsilon,B_k-\delta)\) is nonzero.

Here is a short irreducibility check that also handles the exception. A monic proper factor \(F\) of \(P_h\pm1\) of degree at most \(h/2\) must take only the values \(\pm1\) at the \(h\) consecutive integer roots of \(P_h\). Hence \(F^2-1=P_h\), which is possible only for the plus sign and \(h=4\), where \(P_4+1=(T^2+5T+5)^2\). To verify the latter uniqueness, the \(h-1\) critical points of \(P_h\) interlace its roots. For \(h\ge6\) the absolute value at every gap midpoint already exceeds 1: the central gap minimizes the absolute product and at \(h=6\) it is \(225/64\); consecutive central minima thereafter increase by a factor at least \(7/2\). Thus no critical value is \(\pm1\). For \(h=2,3,4,5\), the resultants with the derivative, in sign order \(P_h-1,P_h+1\), are \((-5,3),(23,23),(-448,0),(38569,38569)\). Translation by the interval of roots gives the same assertion for \(B_k\pm1\). In every case the mean root of an irreducible factor is the center of the underlying root interval (also for the exceptional quadratic). The centers \(-(h+1)/2\) and \((k-1)/2\) differ, so there is no common factor.

Every root is within distance one of an underlying factor root, and \(\log|{\rm Res}|\ll hk\log(2+h+k)\). For \(1\le h\le H,1\le k\le K\), all four signs therefore give at most
\[
                  O(H^2K^2\log(2+H+K)/\log Y)
\]
primes \(p\in[Y,2Y]\) allowing such a path. In particular \(HK\le Y^{1/2-\epsilon}\) makes it absent on a relative density-one set of primes. One may start from a square hit at \(n\), but this count uses only its tame reduction.

## Actual mirrored lifts and a discriminant digit

Now assume \(n,n+h\) and their reflected rows \(p-1-n,p-1-n-h\) are all actual contacts with signs \(\pm1\) mod \(p^e\), \(e\ge3\). Multiplying the reflected products by the sign \((-1)^h\) shows that the same polynomial \(F=P_h-\epsilon\) satisfies \(F(n)\equiv F(n-p)\equiv0\bmod p^e\). Center at \(x=n-p/2\in\mathbb Z_p\). Taylor averaging and the divided difference give
\[
                         F(x)\equiv F'(x)\equiv0\pmod{p^2}.
\]
Thus \(p^2\) divides the integer discriminant of \(F\), by resultant Bézout. If its reduction has just this one double root and all others simple, the local Hensel quadratic gives **exactly** \(v_p(\operatorname{disc} F)=2\). In fact the centered linear coefficient of that quadratic vanishes mod \(p^2\), and its constant coefficient is \(-p^2/4\bmod p^3\), by plugging in the same two lifted values \(x\pm p/2\). The other factors and the inter-factor resultants have unit discriminants. Equivalently if \(F''(x)\) is a unit, the nearby critical value has leading term \(-p^2 F''(x)/8\bmod p^3\).

For the exceptional opposite-sign lag four, the two path deviations are squares of \(Q(n)\) and \(Q(n-p)\), with \(Q(T)=T^2+5T+5\). Their difference before squaring is \(p(2n+5-p)\), of exact depth one for \(p>5\) at a tame contact, because \((2n+5)^2\equiv5\bmod p\). At least one of the two squared deviations has depth exactly two. In fact a single opposite-sign lag-four pair of physical rows cannot both have depth three: then \(p^2\mid Q(n)\), while \(0<Q(n)<p^2\) for \(0\le n\le p-5\).

## Asymmetric square lifts have a carry condition

If \(n,n+h,p-1-n,p-1-n+k\) all have actual signs \(\pm1\bmod p^2\), the two signed polynomials \(F=P_h-\epsilon\) and \(G=B_k-\delta\) satisfy \(F(n)=G(n-p)=0\bmod p^2\). Set \(R(U)={\rm Res}_T(F(T),G(T-U))\in\mathbb Z[U]\). A necessary condition is
\[
                  p\mid R(0),\qquad R(0)/p+R'(0)\equiv0\bmod p
\]
by \(p^2\mid R(p)\). This is an actual square-level carry beyond the tame resultant. If the unreflected depth-two template \(n-k,n,n+h\) with the same ratios is also witnessed at that prime, then \(p^2\mid R(0)\) and \(p\mid R'(0)\). No frequency bound for the carry, or for isolated owners, is claimed.


## Finite check of the endpoint and reflected distinctions

An exact modular scan of `17 <= p <= 100000`, `4 <= n < p`, over 9586 primes and 454,358,152 rows, gives the following `(p,n)` pairs:
- Shift `+1`: (47,23), (71,7), (563,562), (613,229).
- Shift `-1`: (31,15), (107,105), (571,112), (971,609), (4931,4929).

The midpoints at 31 and 47 really have both square-level reflected contacts, while the nontrivial isolated rows show why an endpoint test cannot handle the general problem. At 563 the reflected row is the boundary row 0 (the Wilson quotient 0 test); at 107 and 4931 it is row 1 (the Wilson quotient 1 test). Boundary rows are not counted in the displayed scan. This is finite evidence only.

The following integer arithmetic is exact in the scan, since every product in the remainder chain is less than `100000^3 < 2^53`.

```javascript
const P = 100000, s = new Uint8Array(P + 1), plus = [], minus = [];
for (let p = 2; p <= P; p++) {
  if (s[p]) continue;
  for (let j = p*p; j <= P; j += p) s[j] = 1;
  if (p < 17) continue;
  let f = 1, m = p*p;
  for (let n = 1; n < p; n++) {
    f = (f*n) % m;
    if (n < 4) continue;
    if (f === m - 1) plus.push([p,n]);
    if (f === 1) minus.push([p,n]);
  }
}
```
