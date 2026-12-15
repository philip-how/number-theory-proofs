# Polynomial-width gaps for large prime factors of shifted factorials

Fix $B\ge1$ and a real slope $\lambda\ge1$. For almost every positive integer $n$, none of the shifted factorials $n!+c$ with $0<|c|\le B$ has a prime divisor $p>n$ in the band
$$
 |p-\lambda n|\le w(n)
$$
whenever $w(n)=o(n^{1/4}(\log n)^{3/4})$. For rational $\lambda$, the width can be $o((n\log n)^{1/3})$. These statements exclude prime divisors, not merely squared prime divisors, and hold even if the shift is chosen separately at every row from the finite menu.

No conclusion is drawn about primes away from the band. In particular this does not prove squarefree infinitude for any fixed shift.

## Arbitrary real slopes

We use the [resultant obstruction for three nearby hits](shifted-factorial-prime-hit-corridors.md). There is an integer $L=L(B)$ such that if the positive gaps $a,b$ between three hit rows are both at least $L$, then a prime $p$ larger than each row must divide the nonzero resultant
$$
 R_{a,b;\mathbf c} =
 \operatorname{Res}_x\left(c_0\prod_{j=1}^a(x+j)-c_1,\
                c_1\prod_{j=1}^b(x+a+j)-c_2\right)
$$
for their three shifts $\mathbf c=(c_0,c_1,c_2)$. This resultant has logarithmic absolute value $O_B((a+b)^2\log(2+a+b))$.

Define $d(p)$ as the least $a+b$ for which such a resultant is divisible by $p$, with $d(p)=\infty$ if none does. In any interval of row indices of span less than $d(p)$, the prime $p$ hits at most $2L$ rows smaller than $p$. Indeed among $2L+1$ hits, rows numbered $1,L+1,2L+1$ would give successive gaps at least $L$.

For $D\ge2$, there are $O_B(D^2)$ resultants at scales $a+b\le D$. A nonzero integer $R$ has at most $\log|R|/\log X$ prime divisors exceeding $X$, so
$$
 \#\{p>X: d(p)\le D\}
 \ll_B D^4\log(2D)/\log X. \tag{1}
$$

To count witness pairs $(n,p)$ with $X\le n\le2X$, take $1\le w\le X$ to bound the width on that interval, and set $D_0=\lfloor(X/\log X)^{1/4}\rfloor$. Each prime appears in the band on an interval of at most $O_\lambda(w+1)$ rows. Those with $d(p)>D_0$ contribute $O_{B,\lambda}((X/\log X)(1+w/D_0))$ pairs: there are $O_\lambda(X/\log X)$ primes in the full ambient range, and each prime's row interval can be partitioned into blocks of span less than $D_0$.

For a dyadic class $D/2<d(p)\le D\le 2D_0$, the same cap on blocks of span less than $D/2$ gives $O_{B,\lambda}(1+w/D)$ pairs per prime. By (1), summing these classes contributes
$$
 \ll_{B,\lambda}\frac{D_0^4+wD_0^3}{\log X}\log(2D_0).
$$
This is within the preceding bound because $D_0^4\log(2D_0)=O(X)$. Altogether,
$$
 \#\{(n,p):\text{witness in the band}\}
 \ll_{B,\lambda} \frac{X}{\log X}
      +\frac{wX^{3/4}}{(\log X)^{3/4}}. \tag{2}
$$
This is $o(X)$ at the stated widths. Applying the bound on dyadic intervals gives an exceptional set of natural density zero.

## Rational slopes: a two-hit argument

Write $\lambda=a/b$ with positive integers $a,b$, and set $s=an-bp$ for the first row of a pair of hits for $p$. If the gap to the next hit in the band is $h$, then $|s|\le bw$ and the divisibilities at both hits imply
$$
 p\ \bigg|\ F_{s,h;c_0,c_1}
 :=c_0\prod_{j=1}^h(s+aj)-c_1a^h .
$$
This follows by cancelling $n!$ modulo $p$ and reducing $an$ to $s$ modulo $p$.

There is a fixed $L'=L'(B,a)$ such that no $F_{s,h;c_0,c_1}$ vanishes for $h\ge L'$. Indeed a zero would give a rising product at the rational argument $s/a$ equal to $c_1/c_0\ne0$. The [nearest-root bound](shifted-factorial-prime-hit-corridors.md) puts $s/a$ within $B4^{h-1}/(h-1)!$ of a negative integer index of the product. Once this is less than $1/a$, it would force exact coincidence and a zero product, which is impossible.

For each prime $p$ define $\delta(p)$ to be the least distance between two of its hit rows in the band that are separated by at least $L'$, or infinity when there is no such pair. Hence $p$ has at most $L'$ hits in every interval of row-span less than $\delta(p)$. For $D\ge2$, all primes with $\delta(p)\le D$ divide at least one of the nonzero integers above with $L'\le h\le D$. These integers have logarithmic absolute value $O_{B,a,b}(h\log(2+w+D))$. Summing over the $O_b(w+1)$ possible $s$, the finite menu and $h\le D$ gives
$$
 \#\{p>X:\delta(p)\le D\}
 \ll_{B,a,b} \frac{(w+1)D^2\log(2+w+D)}{\log X}.
$$

Set $D_0=\lfloor\sqrt{X/(w\log X)}\rfloor$; it tends to infinity throughout the widths considered. Those with $\delta(p)>D_0$ contribute $O_{B,a,b}((X/\log X)(1+w/D_0))$ pairs. For a dyadic class $D/2<\delta(p)\le D$ below this cutoff, apply the block cap at scale $D/2$, multiply the prime count by $O_{B,a,b}(1+w/D)$, and sum geometrically. Since $\log(2+w+D_0)=O(\log X)$, the total from these classes is $O_{B,a,b}(wD_0^2+w^2D_0)$. Altogether
$$
 \#\{(n,p):\text{witness in the band}\}
 \ll_{B,a,b}\frac{X}{\log X}+\sqrt{\frac X{\log X}}\,w^{3/2}.
$$
This is $o(X)$ when $w=o((X\log X)^{1/3})$, uniformly over all shifts in the menu.

## Power-sized, row-dependent shifts

The arguments also give a uniform statement with a growing menu. On $[X,2X]$, let $B\le X^\tau$ and $w\le X^\beta$, with fixed $\tau,\beta\ge0$. The exceptional set is still $o(X)$ when
$$
 4\beta+3\tau<1
 \quad\text{for any fixed real slope},\qquad
 3\beta+2\tau<1
 \quad\text{for any fixed rational slope}.
$$
In particular, any $B=X^{o(1)}$ is allowed with fixed $\beta<1/4$ or $\beta<1/3$, respectively.

For a real slope, pick a power cutoff $D_0=X^d$ with $\beta<d<(1-3\tau)/4$. The separation threshold can be chosen $L=O(1+\log(2B)/\log\log(3B))=O(\log X/\log\log X)$, by Stirling. The resultant count picks up a factor $O(B^3)$ for the possible shift triples. The general absolute bound
$$
 |R_{a,b;\mathbf c}|\le B^{a+b}(a+b+B+1)^{ab}
$$
from the preceding note has logarithm $O(D^2\log X)$ at scales $a+b\le D\le 2D_0$. The exceptional dyadic classes therefore give $O_\lambda(L B^3(D_0^4+wD_0^3))=o(X)$ pairs. The large-scale classes give $O_\lambda((LX/\log X)(1+w/D_0))=o(X)$.

For rational $\lambda=a/b$, instead choose $\beta<d<(1-2\tau-\beta)/2$. Now $L'=O_a(1+\log(2B)/\log\log(3B))$ suffices to exclude exact zeros, and the two-hit count picks up a factor $O(B^2)$. The exceptional dyadic classes give $O_{a,b}(L' B^2(w D_0^2+w^2 D_0))=o(X)$, and the large-scale classes give $O_{a,b}((L'X/\log X)(1+w/D_0))=o(X)$. This permits a different choice of nonzero shift at every row without assuming independence or randomness.
