# Large prime divisors of nearby shifted factorials

This note proves a short-interval multiplicity bound for the same prime or prime power dividing several shifted factorials. It controls isolated large prime divisors even in an adversarially chosen short list of primes, or around a center that stays nearly constant within each short block. It does not show that any fixed shifted factorial is squarefree infinitely often.

## A resultant obstruction to three hits

Let $c\ne 0$ be an integer, $a,b,e\ge1$, and $p>n+a+b$ a prime. Suppose $p^e$ divides one of the two shifts $m!\pm c$ at each of $m=n,n+a,n+a+b$, with signs allowed to vary. Then
$$
 e\log p\le ab\log(a+b+1).
$$
Indeed $p\nmid c$ (the factorials are units), and cancelling the shifts between successive rows gives
$$
 P(x)=\prod_{j=1}^{a}(x+j)-\epsilon,\qquad
 Q(x)=\prod_{j=1}^{b}(x+a+j)-\eta,\qquad
 P(n)\equiv Q(n)\equiv0\pmod {p^e},
$$
for some $\epsilon,\eta\in\{1,-1\}$. The integer resultant is an integer-polynomial combination of $P,Q$, so it is divisible by $p^e$.

To see that the resultant is nonzero, suppose $z$ is a common complex root. In each of the disjoint blocks of factors at least one has absolute value at most one. Their indices differ by at most two. If they differ by two, equality in the triangle inequality forces $z$ to be the negative of the intervening index, making one of the factors zero. Hence the indices are $a,a+1$. With $u=-z-a$, we have $|u|,|1-u|\le1$ and $0<\operatorname{Re}u<1$ (the endpoints $u=0,1$ would make a factor zero). The products then give
$$
 |u|\le 1/(a-1)!,\qquad |1-u|\le1/(b-1)!.
$$
The bounds are strict when the corresponding lengths exceed one. If both lengths are at least three, they contradict $1\le |u|+|1-u|$. If either is one, the corresponding factor has modulus one and equals $1$ or $-1$; no such non-endpoint lies in the lens for $u$ or for $1-u$ on the real line. If either is two, interchange $u$ and $1-u$ as needed. The equation for the length-two block is $u(u+1)=\pm1$. Only $t=(\sqrt 5-1)/2$ lies in the lens. For the other block, length at least four is impossible since $1-t>1/6$; lengths two and three give respective absolute products $3-4t$ and $13-19t$, neither equal to one.

Every root of $P$ lies within distance one of some $-j$ with $1\le j\le a$. Consequently at a root $z$ we have $|Q(z)|\le(a+b)^b+1\le(a+b+1)^b$. Multiplication over the $a$ roots proves the bound.

For every fixed $e\ge1$ and $0<K<\sqrt{8e}$, consider an interval of factorial indices of length at most
$$
 H=K\sqrt{\log X/\log\log X}
$$
with all indices at least $X$. Any prime $p$ can meet at most two indices in that interval at which $p$ exceeds the index and $p^e\mid m!\pm c$. Otherwise the three indices supply $p>X$ and
$$
 ab\log(a+b+1)\le (H^2/4)\log(H+1)
   =(K^2/8+o(1))\log X< e\log p.
$$
In particular a prime need not exceed the *entire* interval, only each index that it hits.

## A simultaneous finite menu of shifts

Fix an integer $B\ge1$, and allow any nonzero shift with $|c|\le B$ at each row. Choose an integer $L=L(B)$ such that $B4^{d-1}/(d-1)!<1/3$ for every $d\ge L$. The same intervals have at most $2L$ hits per prime, uniformly over the whole menu, once $X$ is large enough.

For the proof, if a rising product of length $d$ equals a complex number of absolute value at most $B$, pick a nearest index $i$ to its argument $-z$. For every $j\ne i$, $|z+j|\ge |j-i|/2$. It follows that
$$
 |z+i|\le \frac{B\,2^{d-1}}{(i-1)!(d-i)!}
 \le \frac{B\,4^{d-1}}{(d-1)!}.
$$
If both adjacent block lengths are at least $L$, the complex roots for the two blocks lie in disjoint disks of radius $1/3$ around their respective negative indices. For shifts $c_0,c_1,c_2$ at the three rows, use the integral polynomials $c_0\prod_{j=1}^a(x+j)-c_1$ and $c_1\prod_{j=1}^b(x+a+j)-c_2$. Their nonzero resultant has absolute value at most
$$
 B^{a+b}(a+b+B+1)^{ab}.
$$
Indeed the first polynomial has leading coefficient of modulus at most $B$ and its roots are within distance $B$ of a negative index; the second polynomial evaluated at any such root has modulus at most $B(a+b+B+1)^b$. The resulting extra term $H\log B$ is $o(\log X)$. With $2L+1$ hits, use hits numbered $1,L+1,2L+1$ to make both gaps at least $L$.

## Adaptive short lists and narrow bands

Partition $[X,2X]$ into blocks of length $\lfloor H\rfloor$ and assign each block any list of at most $S$ primes, independent of the lists in other blocks. The number of rows with a witness $p>n$ from their block's list is $O(XLS/H)$, where $L$ is the finite-menu constant. In particular, even adversarially selected lists of $o(H/L)$ primes per block can only account for $o(X)$ rows.

If the assigned list comprises all primes in a band of width $2w$ around a prescribed center at each row, and that center oscillates by at most $V$ in each length-$H$ block, the whole candidate band in a block has length $O(V+w+1)$. The uniform short-interval upper bound $\pi(u+v)-\pi(u)\ll v/\log v$ (the $q=1$ case of [Montgomery–Vaughan's Brun–Titchmarsh inequality](https://doi.org/10.1112/S0025579300004708)) and the hit cap give
$$
 \#\{n\in[X,2X]:\text{a hit}\}
 \ll_{B,e,K}\frac{X}{H}\frac{V+w+2}{\log(V+w+2)}.
$$
For instance, if $V=0$ the centers can be arbitrary and unrelated between blocks. Width $w=O(H)$ gives $O(X/\log\log X)$ exceptions, and $w=o(\sqrt{\log X\,\log\log X})$ gives $o(X)$. The same bounds hold when $V=O(H)$, but for a fixed center $\lambda n$ with $\lambda\ge1$ there is a simpler and stronger bound: each integral offset from $\lfloor\lambda n\rfloor$ is injective in $n$, so the prime number theorem alone gives $O_\lambda(X(w+1)/\log X)$ candidate rows. The new conclusion is useful without that injectivity, notably for bands constant on each block. It does not control all primes $p>n$.

## The nearest actual primes

The same cap provides a conclusion that does not require a bound on individual prime gaps. Let $K_0=K_0(X)\ge1$. For each $n\in[X,2X]$, select the first $K_0$ actual primes above $\lambda n$, and optionally the first $K_0$ below it, with $\lambda\ge1$ fixed. Only selected primes $p>n$ are counted as witnesses. If $K_0=o(H)$, all selected primes are safe on all but $o(X)$ rows, even for $e=1$ and any fixed finite shift menu.

Indeed a fixed prime belongs to either of these lists on an interval of rows: for example the $K_0$-successor list selects $p_j$ precisely when the center lies in $[p_{j-K_0},p_j)$, up to the harmless convention at endpoints. Over the relevant primes, there are $O_\lambda(X/\log X)$ such intervals, by the prime number theorem: the first $K_0$ primes beyond all the centers are still $O_\lambda(X)$. The sum of lengths (number of integer rows) of the membership intervals is at most $2K_0(X+1)$. Applying the hit cap on consecutive $H$-blocks separately to each membership interval gives the bound
$
 O_{\lambda,B,e,K}\!\left(\frac{X}{\log X}+\frac{K_0 X}{H}\right).
$
More generally, if a prime selector produces a total of $J$ membership intervals of total integer length $T$ (summing over primes), the same proof gives $O(L(J+T/H))$ witness incidences $(n,p)$, and hence at most as many witness rows. The lists can be chosen without regard to whether primes happen to fall inside a predetermined narrow tube.

Two consequences:
- In the ordinary linear tube $|p-\lambda n|\le w$, with $1\le w\le X$, each prime has a row interval of length $O_\lambda(w+1)$. Combining the multiplicity cap with the prime number theorem now gives $O_{\lambda,B,e,K}((X/\log X)(1+w/H))$ witness incidences. Thus almost all rows avoid **every** prime in the tube for $w=o(H\log X)$, beyond the bound from injectivity alone. If the eligible primes are a prescribed sparse subset with $A_X$ primes in the full ambient range, replace $X/\log X$ by $A_X$; this can give polynomial-width exclusions for that subset.
- For fixed $\lambda\ge1$, even $K_0$ as large as $X^\delta$ with fixed $0<\delta<1$ is allowed in the successor list (the ambient range remains $O_\lambda(X)$). The same incidence bound shows that, outside $O_{\lambda,B,e,K}(X/\sqrt H)$ rows, at most $K_0/\sqrt H$ of their $K_0$ successors are witnesses. This is a statement about the fraction of selected primes, not a row-wise guarantee of no square witnesses.

## Slowly growing shift menus

The bound also holds simultaneously over all nonzero integer shifts of absolute value at most $B=B(X)$ when
$$
 \log(2B)=o(\log\log X\,\log\log\log X).
$$
Use $H=k\sqrt{\log X/(\log\log X+\log(2B))}$ with a sufficiently small positive fixed $k$. Then $\log H\sim\frac12\log\log X$; the resultant estimate is less than $\log X$ on taking logarithms, since the $H\log B$ term is $o(\log X)$ and the other term is bounded by $(H^2/4)\log(H+B+1)$. By Stirling one can take $L\ll 1+\log(2B)/\log\log(3B)=o(\log H)$. With block oscillation and width both $O(H)$, the prime-counting argument now gives $O(XL/\log H)=o(X)$ exceptional rows, uniformly over the whole growing menu. For instance, $B=(\log X)^C$ for any fixed $C>0$ gives $O_C(X/\log\log\log X)$ exceptions for width $O(\sqrt{\log X/\log\log X})$. As before, the assertion concerns $p>n$; it also applies without change to a shift chosen separately at every row within the allowed range.

## Exact census for the shifts $+1$ and $-1$

For all $n\ge2$ and all primes $p\le100{,}000$, there are precisely 13 triples $(n,p,c)$ with $c\in\{-1,1\}$ and $p^2\mid n!+c$. They are listed below. This is exhaustive in $n$ for those primes: a prime $p\le n$ cannot divide either shift, and $p=2$ is never a divisor.

| $n$ | $p$ | $c$ |
|---:|---:|---:|
| 4 | 5 | +1 |
| 5 | 11 | +1 |
| 9 | 11 | -1 |
| 12 | 13 | +1 |
| 15 | 31 | -1 |
| 23 | 47 | +1 |
| 7 | 71 | +1 |
| 105 | 107 | -1 |
| 562 | 563 | +1 |
| 112 | 571 | -1 |
| 229 | 613 | +1 |
| 609 | 971 | -1 |
| 4929 | 4931 | -1 |

The three rows $n=p-1$ are Wilson-prime cases. There are also three rows $n=p-2$, three exact midpoints $n=(p-1)/2$, and four outside those three families. The census includes all 454,377,353 pairs with $2\le n<p$ for the 9,591 odd primes tested; it found 21,549 tame hits for $c=-1$ and 21,533 for $c=+1$. An independent modular-factorial loop using $n!\bmod p^2$ agreed exactly.

This checker keeps $n!=a+pb\bmod p^2$ with $0\le a,b<p$, so the only products are below $p^2$ and every integer operation is exact in JavaScript's safe integer range.

~~~javascript
const N = 100000;
const composite = new Uint8Array(N + 1);
for (let p = 2; p*p <= N; ++p)
  if (!composite[p])
    for (let k = p*p; k <= N; k += p) composite[k] = 1;

const hits = [];
let primes = 0, pairs = 0, minus = 0, plus = 0;
for (let p = 3; p <= N; p += 2) {
  if (composite[p]) continue;
  ++primes;
  let a = 1, b = 0;
  for (let n = 2; n < p; ++n) {
    ++pairs;
    const t = a*n;
    const q = Math.floor(t/p);
    a = t-q*p;
    b = (b*n+q)%p;
    if (a === 1) {
      ++minus;
      if (b === 0) hits.push([n,p,-1]);
    } else if (a === p-1) {
      ++plus;
      if (b === p-1) hits.push([n,p,1]);
    }
  }
}
const expected = [[4,5,1],[5,11,1],[9,11,-1],[12,13,1],
  [15,31,-1],[23,47,1],[7,71,1],[105,107,-1],[562,563,1],
  [112,571,-1],[229,613,1],[609,971,-1],[4929,4931,-1]];
if (primes !== 9591 || pairs !== 454377353 ||
    minus !== 21549 || plus !== 21533 ||
    JSON.stringify(hits) !== JSON.stringify(expected)) throw new Error("mismatch");
~~~


### Extension through 200,000

There are no additional hits for \(100{,}000<p\le200{,}000\). The extension tested 8,392 further odd primes and 1,255,187,492 pairs \((n,p)\), \(2\le n<p\), and found 19,006 tame contacts for \(c=+1\) and 18,638 for \(c=-1\), none lifting to a square. Thus the table above is also exhaustive through \(200{,}000\), covering 17,983 odd primes and 1,709,564,845 pairs in total.

The digit-based checker can be repeated with \(N=200{,}000\) and first prime candidate \(100{,}001\), checking the extension counts and an empty hit list. An independent loop used \(\texttt{f=(f*n)\%(p*p)}\) with \(\texttt{f}=1\) at each prime and tested residues 1 and \(p^2-1\). This loop is exact in this range because \(fn<p^3\le8\cdot10^{15}<2^{53}\). It independently found the same empty extension.


### Extension through 300,000

The next band \(200{,}000<p\le300{,}000\) contains 8,013 odd primes and 1,999,890,275 tested pairs. The digit checker found 18,039 tame contacts for \(c=+1\), 18,001 for \(c=-1\), and no square lifts. The same thirteen triples are therefore exhaustive through \(300{,}000\), now over 25,996 odd primes and 3,709,455,120 pairs in total. To reproduce this band use the original two-digit checker, \(N=300000\), and start at \(p=200001\); unlike the direct single-residue multiplication, its products are bounded by \(p^2<2^{53}\) throughout. The computation used reciprocal multiplication in the quotient step with an exact residue correction: whenever a true quotient is not integral it is at distance at least \(1/p\) from the nearest integer, well beyond the floating-point rounding error in this range; if it is integral the correction also covers rounding to the next or previous integer.

## A smaller radical for the transfer marker

For \(X\le n<n+h\le2X\), write \(R=(n+h)!/n!\). Its prime radical satisfies
\[
 \log\operatorname{rad}(R)\le \vartheta(h)+\log {n+h\choose h}
 \le h\log(X/h)+O(h).
\]
In fact primes at most \(h\) cost at most \(\vartheta(h)=O(h)\), while each larger prime dividing \(R\) survives in \(R/h!\). This uses the logarithmic size of the binomial coefficient, not the size of the whole factorial ratio.

For fixed nonzero shifts \(c,d\), put \(F=cR-d\), which is nonzero for all sufficiently large \(X\). A prime power dividing both \(n!+c\) and \((n+h)!+d\) divides \(F\). Apply the [independently kernel-checked effective rational abc bound](https://math.mit.edu/~drew/abc/#effectiveabc) to the sum or difference between \(cR\) and \(d\), after dividing by their common factor, which divides the fixed integer \(d\). The largest term has logarithm \(h\log X+O(h+1)\), and the radical of the triple is at most a fixed constant times \(\operatorname{rad}(R)\operatorname{rad}(|F|)\). Consequently the logarithmic mass of all repeated shared divisors obeys
\[
 \sum_p \left(v_p\!\left(\gcd(n!+c,(n+h)!+d)\right)-1\right)_+\log p
 \le h\log(X/h)+O_{c,d}\!\left(h+\frac{h\log X}{\log_3(h\log X)}\right)
\]
for sufficiently large \(X\), with three-fold natural logarithm. The bound retains the leading coefficient of the binomial estimate. It is smaller than the size bound \(h\log X+O(h)\) at nearly linear gaps.

For example, fix \(A\ge0\). If \(\log p\ge X/(\log X)^A\), a shared square \(p^2\) is impossible for
\[
 h\le c_1\,\frac{X\log_3 X}{(\log X)^{A+1}}
\]
with a sufficiently small constant \(c_1>0\) for the fixed shifts and \(A\). For smaller gaps \(h\le X/(\log X)^{A+2}\), the transfer marker size alone suffices. In the remaining range \(\log(X/h)=O_A(\log\log X)\), and the effective abc term dominates the bound and is less than \(\log p\) by the choice of \(c_1\). This gains a factor of \(\log_3 X\) over the direct size test. Likewise for fixed \(0<\beta<1\), a shared square with \(\log p\ge X^\beta\) requires
\[
 h\ge(1-o(1))\frac{X^\beta}{(1-\beta)\log X}.
\]
Here the binomial term is \((1-\beta+o(1))h\log X\) at the comparison scale and the abc error is \(o(h\log X)\); much smaller gaps are excluded by marker size. Both arguments are uniform over any fixed finite menu of shifts. These are shared-divisor restrictions, and do not exclude a square that only occurs at one row.


### Extension through 1,000,000 (28 December 2026)

**The same thirteen triples listed above are exhaustive for every odd prime p≤1,000,000 and every n≥2.** There are 78,497 odd primes and 37,550,245,027 tested pairs 2≤n<p. The new seven bands were independently checked using two distinct modular representations, with identical prime and pair counts and no further square lifts. This is an exact finite certificate, not an asymptotic exclusion or fixed-shift squarefree-infinitude theorem.

| Prime band | Primes | Tested pairs | Tame +1 | Tame −1 | Square lifts |
|---|---:|---:|---:|---:|---:|
| 300001–400000 | 7863 | 2749378691 | 17731 | 17716 | 0 |
| 400001–500000 | 7678 | 3455319308 | 17360 | 17375 | 0 |
| 500001–600000 | 7560 | 4157575030 | 16860 | 16903 | 0 |
| 600001–700000 | 7445 | 4838445077 | 16880 | 16889 | 0 |
| 700001–800000 | 7408 | 5555362310 | 16796 | 16741 | 0 |
| 800001–900000 | 7323 | 6223654181 | 16356 | 16348 | 0 |
| 900001–1000000 | 7224 | 6861055310 | 16037 | 16164 | 0 |
| New total | 52501 | 33840789907 | 118020 | 118136 | 0 |

Combined tame totals are +1: 176,598; −1: 176,324. Independent prime enumeration checks the band and pair totals, and an independent direct modular loop through 100,000 reproduces the original thirteen triples. Prime 2 and primes ≤n cannot divide either unit shift, so no further n are omitted for these primes.

**Reproducible checkers.** [Two-digit AVX-512 checker](../checks/factorial-unit-square-census-avx512-digits.cpp) and [single-residue AVX-512 checker](../checks/factorial-unit-square-census-avx512-direct.cpp). On a machine supporting AVX512F/DQ, compile either using `g++ -O3 -march=native -fopenmp source.cpp -o census`, then `OMP_NUM_THREADS=1 ./census 300001 1000000` or use the seven individual bands. Do not use fast-math flags.

The digit checker stores n!≡a+pb (mod p²), with 0≤a,b<p. At each step t=an, q=floor(t/p), a=t−pq, b=(bn+q) mod p. Active-lane integer intermediates are at most p²+p; inactive lanes also remain bounded by (10⁶)²+10⁶<2⁵³. Reciprocal multiplication and floor only estimate the quotient (error <10⁻⁸, so at most one off); exact integral FMA residual signs/comparisons and ±p correction recover the quotient exactly. Both digits therefore remain exact. The single-residue checker instead stores f=n! mod M with M=p², computes x=fn exactly as a 64-bit integer (<10¹⁸<2⁶³), estimates q=floor(x/M) from binary64 conversion and reciprocal multiplication (at most one off), and computes r=x−qM and ±M corrections using **integer** SIMD. The product qM is below 10¹⁸+10¹²<2⁶³, and the corrected residue is exact. It directly tests f=1 or M−1, not tame digits or floating-point FMA. In both implementations only n<p are counted. All reported square contacts are also checked by exact modular multiplication.

The two implementations independently exhausted all 33.84 billion new pairs, so the earlier list remains complete within the stated bound. Nothing here excludes a contact at a larger prime.
