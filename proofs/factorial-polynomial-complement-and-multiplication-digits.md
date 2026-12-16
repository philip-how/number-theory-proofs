# Exact complementary digits in polynomial factorial families

*AI-assisted proof note, December 2026. These are exact first- and second-digit constraints on actual contacts. They do not bound isolated generic contacts.*

Let \(p\) be odd, \(0\le n<p\), \(k=p-1-n\), and \(\sigma=(-1)^{n+1}\). Write \(W=((p-1)!+1)/p\), and let \(\Delta=H_k-W\bmod p\), where \(H_k=\sum_{j=1}^k j^{-1}\bmod p\). Wilson reflection gives \(n!k!\equiv\sigma(1+p\Delta)\bmod p^2\).

## 1. Reciprocal polynomials

For \(F(X,Y)\in\mathbb Z[X,Y]\) of degree at most \(D\) in \(Y\), define the reciprocal polynomial in each row parity by
\[
 G(X,Y)=Y^D F(-1-X,\sigma/Y).
\]
If \(p\mid F(n,n!)\), then \(p\mid G(k,k!)\), and the exact identity of quotient digits is
\[
 \frac{G(k,k!)}p\equiv (k!)^D\!
 \left[\frac{F(n,n!)}p-F_X(n,n!)-\Delta\, n! F_Y(n,n!)\right]\pmod p .
\]
Indeed at the two arguments used by \(G(k,k!)\) one has \(-1-k=n-p\) and \(\sigma/k!\equiv n!(1-p\Delta)\bmod p^2\); expand the fixed polynomial to first order. In particular, when \(F_Y\ne0\bmod p\), the second contact can be a square simultaneously with the first only at the stationary value \(\Delta=-F_X/(n!F_Y)\). At a tame contact this condition is also sufficient for the two square conditions to agree. If \(F\) is separable and independent of its first argument, one may omit finitely many discriminant and leading-coefficient primes; stationarity then reduces to \(\Delta=0\). Self-reciprocal families such as \(F(Y)=Y^2+1\) give an exact square-to-simple injection within the same family away from this stationary value.

For the moving shift \(F(X,Y)=Y+C(X)\) with \(p\nmid C(n)\), write \(B=C(-1-k)k!+\sigma\). For ordinary first-digit divisibility \(p\mid n!+C(n)\),
\[
 B/p\equiv k!\,(n!+C(n))/p+\sigma(C'(n)/C(n)-\Delta)\pmod p .
\]
This identifies the *precise* reflected digit forced by a square at \(n\), not just whether the reflected prime is simple. For \(C\) constant it is the elementary reflection used in the [first-moment bound](factorial-square-reflection-first-moment.md).

## 2. All-depth residue-class multiplication

Let \(d\ge2\), \(p>d\), and \(0\le j\le \lfloor(p-1)/d\rfloor\). For \(p=dm+1\), take \(a_r=rm\) for \(0\le r<d\); for \(p=dm-1\), take \(a_0=0\), \(a_r=rm-1\) for \(1\le r<d\). The following is an exact equality of \(p\)-adic units:
\[
 \frac{(dj)!}{d^{dj}\prod_{r=0}^{d-1}(a_r+j)!/a_r!}
    =\prod_{r=0}^{d-1}\prod_{i=1}^j
       \left(1-\frac{rp}{d(a_r+i)}\right).
\]
Indeed \(d(a_r+i)-rp\) is \(di-r\) in the plus case and \(di-(d-r)\) for \(r>0\) in the minus case (and \(di\) for \(r=0\)); each lists every factor exactly once. All denominators are prime to \(p\). Writing \(H_x^{(\ell)}=\sum_{1\le t\le x}t^{-\ell}\), the \(p\)-adic logarithm of the ratio is therefore
\[
 -\sum_{\ell\ge1}\frac{p^\ell}{\ell d^\ell}
  \sum_{r=0}^{d-1}r^\ell\big(H_{a_r+j}^{(\ell)}-H_{a_r}^{(\ell)}\big).
\]
At first order this gives, with \(q_p(U)=(U^{p-1}-1)/p\bmod p\) on integral \(p\)-adic units,
\[
 q_p((dj)!)= dj\,q_p(d)+
 \sum_r\left(q_p((a_r+j)!)-q_p(a_r!)\right)
 +d^{-1}\sum_r r(H_{a_r+j}-H_{a_r})\pmod p.
\]
Both signs of \(p\) allow reflection of the baseline endpoints because \(a_r+a_{d-r}=p-1\) for \(r>0\). At generic \(j\), however, the shifted endpoints do not all coincide with reflected or baseline endpoints, so multiplication does not pin all the remaining companion digits.


## 3. A first-moment gain for shifted factorial powers

Fix an integer \(q\ge1\). On a collection of signed rows \((p,n,c)\), \(c=\pm1\), \(0\le n<p\), with primes \(P\le p\le 2P\), count \(T_q\) contacts modulo \(p\) and \(S_q\) contacts modulo \(p^2\) of \((n!)^q+c\). Assume the collection is invariant under the reciprocal involution \(n\mapsto p-1-n,\ c\mapsto \sigma^q c\). Then
\[
 S_q\le \tfrac12 T_q+O_q(P^{3/2}/(\log P)^{3/4}).
\]
For even \(q\), one may use either sign alone in an arbitrary symmetric collection of rows. The reciprocal formula gives the bound orbit by orbit away from stationary squares \(\Delta=0\); the fixed points cost \(O(P/\log P)\). Here is why the stationary exceptional estimate extends to all fixed \(q\), despite the quartic resonance.

At each prime \(p\nmid q\) and fixed sign, consecutive stationary square rows a distance \(h\) apart force \(P_h(n)^q=1\bmod p^2\) and \(P_h'(n)=0\bmod p\), with \(P_h(X)=\prod_{j=1}^h(X+j)\). Put \(B_h=P_h^q-1\). A critical point with \(B_h=0\) must be real (all zeros of \(P_h'\) are real) and \(P_h=\pm1\). For \(h\ge5\), in each gap between roots the midpoint product has absolute value at least \(45/32\). To see this, the factors on each side of the gap are successive positive half-integers, and their product for fixed total count is smallest at the balanced split. The absolute value at the unique extremum in the gap is no smaller. For \(h\le4\) direct differentiation leaves just \(h=4, P_4=-1\), and \(P_4+1=(X^2+5X+5)^2\).

For \(q\) even and \(h=4\), use the squarefree polynomial \(B_4/(P_4+1)\) at the nonexceptional gaps (those with \(P_4(n)\not\equiv-1\bmod p\)). The canceled factor is a unit at the starting row so both congruences persist for the quotient. For exceptional gaps \(P_4(n)\equiv-1\bmod p\), two consecutive such gaps would give \(p\mid n^2+5n+5\) and \(p\mid(n+4)^2+5(n+4)+5\); their difference and resultant force \(p\mid 22\). Thus for \(p>11\) at most every other consecutive gap can be exceptional. Discarding them loses only a factor two in the final stationary count, plus \(O(1)\) rows per prime and sign.

In all other cases \(B_h\) itself is squarefree. Its roots (and those of the quotient just used) have modulus at most \(h+1\), since otherwise \(|P_h|>1\). The log absolute discriminant is therefore \(O_q(h^2\log(2h))\). Each distinct starting residue at a short nonexceptional gap contributes at least two to its prime valuation, by the monic local-factor argument in the [factorial reflection proof](factorial-square-reflection-first-moment.md#2-stationary-contacts-have-small-average-incidence). Summing over \(h\le H\) costs \(O_q(H^3\log(2H)/\log P)\); summing long gaps costs \(O(P^2/(H\log P))\). Take \(H=P^{1/2}/(\log P)^{1/4}\), and then use the reciprocal orbit bound. This proves the claimed inequality; it does not show whether \(T_q\) itself has the size predicted by a random residue model.


### Arbitrary fixed separable factorial polynomials

The same first-moment bound holds for any fixed finite family of nonconstant squarefree polynomials \(F(Y)\in\mathbb Z[Y]\), each with \(F(0)\ne0\), on collections of contacts invariant under reflection and reciprocity as in §1. In particular, include the reciprocal partners where needed. The implicit constant can depend on the family. Here separability is over \(\mathbb Q\), and finitely many bad primes may be omitted without affecting the estimate.

To see the extension, fix a common splitting field \(K\) for the family, and let \(\Lambda\) be the finite set of ratios of its nonzero roots. Omit the primes ramified in \(K\) and the finitely many primes at which the coefficients, leading coefficients, or distinct roots fail the necessary unit and separability properties. For a pair of stationary square rows \(n,n+h\) of a fixed \(F\), at any fixed prime ideal \(\mathfrak p\) of \(K\) over \(p\) there are unique roots \(\alpha,\beta\) reducing to \(n!,(n+h)!\); they actually agree with those factorials modulo \(\mathfrak p^2\), by factoring \(F\) and using that all other factors are units there. Consequently, with \(\lambda=\beta/\alpha\in\Lambda\),
\[
 P_h(n)-\lambda\equiv0\bmod\mathfrak p^2,\qquad
 P_h'(n)\equiv0\bmod\mathfrak p.
\]
For all sufficiently large \(h\) depending on the family, the polynomials \(P_h-\lambda\) are separable: all critical points of \(P_h\) are real, and the minimum of the absolute critical values tends to infinity by the balanced midpoint-product argument above. For the finitely many smaller \(h\), the possible starting residues at each \(p\) are at most \(|\Lambda|h\) by the first congruence, so these gaps together cost only \(O_F(P/\log P)\).

For large \(h\), take the norm to \(\mathbb Q\) of each nonzero discriminant (clear the fixed denominators first). Its logarithmic size is \(O_F(h^2\log h)\), since the roots at each complex embedding have modulus at most \(h+O_F(1)\). Just as for rational polynomials, each distinct nontrivial starting residue assigned to one \(\lambda\) contributes at least two to the discriminant valuation at the fixed unramified \(\mathfrak p\), by local factorization at its modular roots. This contribution counts in the integer norm with weight at least \(2\log p\). The same short-gap bound follows by summation over the finite ratio set; the long-gap bound is unchanged. Finally \(\Delta=0\) is still the only stationary exception in §1, since each tame root is simple and its factorial argument is a unit. This proves the claimed general first-moment bound.
