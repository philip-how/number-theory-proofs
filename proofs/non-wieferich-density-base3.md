# A positive lower density of non-Wieferich primes to base 3

*AI-assisted proof note. This adapts the determinant method of [Bachmann](https://arxiv.org/abs/2612.09531), using a different set of harmonic sums and a rectangular choice of index sets. No priority claim is made.*

**Theorem.** The primes $p>3$ for which $3^{p-1}\not\equiv1\bmod p^2$ have lower relative natural density at least $1983/100000=1.983\%$. In particular there are infinitely many such primes. No unproved hypothesis is used.

## 1. Matrix and harmonic correction

Take an integer $N$ divisible by $3$. Use positive half-integers $a<N$; write $A=2a$. Retain $A\equiv1,3\bmod6$ as row indices and $A\equiv3,5\bmod6$ as column indices. There are $2N/3$ indices on each side. We also allow deletion of one shared index from both sides. For $\nu=1,2$ put
$$
 J_\nu(a)=
  \sum_{\substack{0<v<a\\v\equiv a\pm9/4\ (3)}}v^{-\nu}
  -\sum_{\substack{0<v<a\\v\equiv a\pm1\ (3)}}v^{-\nu}.
$$
A congruence between rationals here means that their difference is an integral multiple of $3$. Each sign selects one arithmetic progression, and the two progressions in each sum are disjoint. Define
$$
 K_{aa}=J_2(a),\qquad
 K_{ab}=-2a\,\frac{J_1(a)-J_1(b)}{a^2-b^2}\quad(a\ne b).
$$
The diagonal is present only at shared indices $2a\equiv3\bmod6$. Put $E_a(t)=(t+a)^{-1}-(t-a)^{-1}$ and $O_b(t)=(t+b)^{-1}+(t-b)^{-1}$.

For $p>N$ let $S_p=3\mathbb Z\cap(2p,9p/4)$. When the denominators at the corresponding endpoint terms and at $t\pm a$ are $p$-units, summing $O_a(t)$ on $S_p$ gives $J_1(a)$ plus the harmonic baseline $2(H_A+H_{-A})$, where
$$
 H_r=\sum_{\substack{4p<j<9p/2\\j\equiv r\ (6)}}j^{-1}\pmod p.
$$
Indeed the shifts $t+a$ and $t-a$ move the two lattices from the baseline interval $(2p,9p/4)$. The added and removed terms at $9p/4$ give the two positive endpoint sums after reflection; those at $2p$ give the two negative sums. Since $\pm9p/4\equiv\pm9/4\bmod3$ as an unordered pair and $\pm2p\equiv\pm1\bmod3$, these are the displayed rational functions independently of $p$. Partial fractions then give $K_{ab}$ plus the analogous difference of baselines when $a\ne b$. For a shared diagonal, $E_a O_a=(t+a)^{-2}-(t-a)^{-2}$; the two baseline residue classes coincide for $2a\equiv3\bmod6$, so they cancel, leaving $J_2(a)$.

The two possible simple-pole baselines have difference $2(2H_3-H_1-H_5)$. Put $q_p(b)=(b^{p-1}-1)/p\bmod p$ and use $H_{\lfloor v\rfloor}^{*}=\sum_{1\le l\le v}1/l$. Translating $j$ by $4p$ gives
$$
 H_1+H_3+H_5 = H^*_{\lfloor p/2\rfloor}-\tfrac12 H^*_{\lfloor p/4\rfloor}.
$$
Dividing the multiples of $3$ by $3$, then translating by $p$, leaves the even integers in $(p/3,p/2)$, giving
$$
 3H_3=\tfrac12\big(H^*_{\lfloor p/4\rfloor}-H^*_{\lfloor p/6\rfloor}\big).
$$
The difference is $3q_p(3)/4$ by [Lehmer's harmonic congruences](https://doi.org/10.2307/1968791). An elementary verification of the particular combination is short: reflection $j\mapsto p-j$ on the odd terms below $p/2$, and then on the odd terms between $p/3$ and $p/2$, gives $H^*_{\lfloor p/4\rfloor}=\tfrac32 H^*_{\lfloor p/2\rfloor}$ and $H^*_{\lfloor p/6\rfloor}=H^*_{\lfloor p/3\rfloor}+H^*_{\lfloor p/2\rfloor}$. Multiplying the permutation $3j-p\lfloor3j/p\rfloor$, $1\le j<p$, modulo $p^2$ gives $3q_p(3)=\sum_{j=1}^{p-1}\lfloor3j/p\rfloor/j=-2H^*_{\lfloor p/3\rfloor}$ modulo $p$, the last step again by reflection. Thus the safe part of $K$ is the sum of the Gram terms $E_a(t)O_b(t)$ for base-3 Wieferich primes.

## 2. The rank bound, including pole rows and columns

Call an index of type L if $p/4<a<p/2$ and $A\equiv5p\bmod6$; it then has $pJ_1(a)\equiv4$. Call it type H if $p/2<a<3p/4$ and $A\equiv3\bmod6$; it has $pJ_1(a)\equiv-2$ and $p^2J_2(a)\equiv-4$. For $N<p\le2N$, first discard every row and column with $a>3p/4$ and every index on the one applicable side with $p/2<a<3p/4$ and $A\equiv5p\bmod6$. The latter type has endpoint poles but no corresponding modular pole term in the sum. Equality at the cutoffs $p/4,3p/4$ cannot occur for a half-integer. At $a=p/2$ there is no pole term and no shared diagonal. For $p>2N$ no discards are needed and only type L can occur.

For clarity, the endpoint denominator tests are as follows. The upper endpoint sums have $4v\equiv2A+3\bmod6$ and $0<4v<4a$. For $a<3p/4$, an upper pole can only be $4v=p$, which requires $a>p/4$ and $A\equiv5p\bmod6$. The lower terms may have $2v=p$ only when $a>p/2$ and $A\not\equiv p\bmod6$. The tests leave exactly the retained types above. In the original Gram functions the corresponding pole locations are $t_a=5p/2-a$ for type L and $t_a=3p/2+a$ for type H, both in $S_p$. A retained index that is neither type is safe for both the endpoint and Gram formula.

Scale every retained pole row or column by $p$. Away from aliases $a+b=p$, the scaled matrix at a Wieferich prime factors modulo $p$ by vectors indexed by $S_p$. Use the usual $E_a,O_b$ vectors on safe indices. On a type L row or column replace its vector by $4$ times the coordinate vector at $t_a$; on a type H row use $2$ and on a type H column use $-2$ at $t_a$. To check these replacements, in a scaled row facing a safe column the leading term is $-2a\,pJ_1(a)/(a^2-b^2)$; at $t_a\equiv-a$ for L and $t_a\equiv a$ for H it is the specified multiple of $O_b(t_a)$. The analogous column uses $E_a(t_b)$. Distinct pole locations give zero when both indices are scaled. The shared H diagonal agrees since $2(-2)=-4$. This proves the rank bound away from the aliases, without treating a singular rational function as an ordinary value modulo $p$.

An alias in the retained rectangle must have one L index and one H index, and only one orientation belongs to the chosen row and column sets. Its two baseline scalers make the entry integral, and its possibly different residue costs at most one in rank. For $N<p\le2N$ write $u=p/N$. The numbers of discarded indices above $3p/4$, discarded endpoint-only indices, and retained aliases are bounded, respectively, by $N$ times
$$
 \tfrac43(1-3u/4)_+,\qquad
 \tfrac13(\min(1,3u/4)-u/2)_+,\qquad
 \tfrac13(u/2-\max(u-1,u/4))_+,
$$
each up to $O(1)$. The Gram factors have at most $p/12+O(1)$ columns. Any additional row or column scalers used for integrality cannot increase the rank of the baseline-scaled surviving submatrix. Thus the normalized rank defect at a Wieferich prime is at least $w(p/N)+O(1/N)$, where
$$
 w(u)=
 \begin{cases}
 3u/4-2/3 & 1<u\le4/3,\\
 u/4 & 4/3\le u\le2,\\
 2/3-u/12 & 2\le u\le8,\\
 0&\text{otherwise}.
 \end{cases}
$$
In particular $\max w=1/2$ and $\int w=133/72$.

## 3. Clearing denominators with logarithmic height at most \(11N^2/6+o(N^2)\)

We give the allocation since the strict height margin is small. At $p\le\sqrt{4N}$ one can clear all denominators with row and column exponents $O(\log N/\log p)$, costing $o(N^2)$ in total. Fix $K_0=8$. For $\sqrt{4N}<p<N/K_0$ scale all rows and columns by $p$, costing $(4/(3K_0)+o(1))N^2$. This clears both endpoint depths and aliases: $a+b,a-b$ each have valuation at most one unless zero, and if both are nonzero and divisible by $p$, then the prefactor $-2a$ cancels one factor. Diagonal endpoint depths are at most two.

For $p\ge N/K_0$ start by scaling each row and column having any endpoint pole by $p$. Nonalias entries are now integral, as are the present diagonals. Use residue blocks of $a\equiv\pm x\bmod p$ with $0<x<p/2$ a half-integer. The residual block $a\equiv0\bmod p$ has $O(K_0)$ indices and can be cleared at $O_{K_0}(1)$ extra exponents per $p$, negligible in the height. In a nonzero block, an off-diagonal alias needs an extra factor of $p$ exactly in the following sufficient allocation rule: cover every cross row–column pair of **distinct indices** except pairs whose two endpoints already have pole scalers. With no pole one extra factor clears the alias, and with one pole one extra makes the total two. Pairs with two poles are already cleared. Each selected vertex in a vertex cover adds one factor of $p$ to its row or column. There are three immediate covers: all rows, all columns, or the union of the rows and columns without pole scalers, since pairs with two poles are already cleared. Use the cheapest of these three. If there is just one row and one column and they are the same index, no extra scale is needed.

Here is a finite rational calculation of the cost averaged over primes, which avoids estimating it by sampled real arithmetic. Put $y=x/p$, $u=p/N$. The potential block indices are $a/p=j\pm y$, for $j\ge1$, together with the center $y$. The inclusion test is $u(j\pm y)<1$. Fix $P=p\bmod6\in\{1,5\}$ and $X_0=2x\bmod6\in\{1,3,5\}$. Then $A\bmod6=2jP\pm X_0$. The least positive odd $k$ with $kp\equiv2A+3\bmod6$ gives the first upper pole at $4a>kp$; the least positive odd $k$ with $kp\equiv A\pm2\bmod6$ gives the first lower pole at $2a>kp$. The markers follow from $4v\equiv2A\pm9\bmod12$ and $2v\equiv A\pm2\bmod6$. Pole flags are consequently constant as $y$ varies in each of $(0,1/4)$ and $(1/4,1/2)$ for a fixed index. The order in which indices are admitted as $u$ decreases is also constant there.

Each increment $c$ in the number of scalers upon admitting an index $j\pm y$ contributes
$$
 \frac{c}{2}\int_{y_0}^{y_1}\left(\min(4,(j\pm y)^{-1})^2-K_0^{-2}\right)\,dy
$$
to the center-and-prime integral. Only indices $j\pm y<K_0$ occur; the cap $4$ matters only for the center with $y<1/4$. Average these integrals over the six pairs $(P,X_0)$. Indeed the centers with any fixed $X_0$ have spacing $3$ in $x$, giving the factor $p/3$ in the center counts, while the prime number theorem in progressions modulo $6$ gives a factor $1/2$. The bounded piecewise integrable functions are alternatively justified by finite upper and lower step approximations (there are finitely many curves for fixed $K_0$). No denominators involve $p>4N$. This integral, plus $4/(3K_0)$ from the lower primes, gives the bound. The code certifies its exact value.

~~~python
from fractions import Fraction as Q

def cover(rows, cols):
    if len(rows) == len(cols) == 1 and rows[0][0] == cols[0][0]:
        return 0
    return min(len(rows), len(cols),
               sum(not pole for _, pole in rows+cols))

def area(j, sign, side, K0):
    a, b = Q(side, 4), Q(side+1, 4)
    if j == 0 and side == 0:
        square = 16*(b-a)
    else:
        square = sign*(1/(j+sign*a)-1/(j+sign*b))
    return (square-(b-a)/K0**2)/2

def height(K0):
    total = Q(0)
    for P in (1,5):
        for X0 in (1,3,5):
            for side in (0,1):
                rows, cols = [], []
                base = old = 0
                for i in range(int(2*K0)):
                    j, sign = (i+1)//2, 1 if i % 2 == 0 else -1
                    A = (2*j*P+sign*X0) % 6
                    upper = ((2*A+3)*P) % 6
                    lower = min(((A+2)*P) % 6, ((A-2)*P) % 6)
                    z = j+sign*Q(2*side+1, 8)
                    pole = 4*z > upper or 2*z > lower
                    if A != 5:
                        rows.append((i,pole))
                        base += pole
                    if A != 1:
                        cols.append((i,pole))
                        base += pole
                    cost = base + cover(rows,cols)
                    total += (cost-old)*area(j,sign,side,K0)
                    old = cost
    return total/6 + Q(4)/(3*K0)
assert height(8) == Q(11,6)
assert height(Q(3,2)) == Q(50,27)
~~~

The rational entries themselves have polynomial real size since the offset sums are harmonic sums on fixed lattices and distinct half-integers are separated by at least one. Hadamard therefore adds only $O(N\log N)$ to the logarithmic height of the cleared determinant.

## 4. Nonvanishing and transfer to relative density

At any sufficiently large base-3 Wieferich prime $q$, set $m=|S_q|$ and $N=3\lceil m/2\rceil$. If $m$ is odd delete one shared index on both sides. Then the two index sets and $S_q$ all have size $m$, and $N=q/8+O(1)$. There are no pole indices or aliases at $q$. The Gram factorization holds, with each of its two factors nonsingular: up to unit row or column scalers they are square Cauchy matrices in the squared nodes $a^2,t^2$ or $b^2,t^2$. The $t\bmod q$ are distinct in $(0,q/4)$, the half-indices have odd doubles below $q/4+O(1)$, and their squared nodes are distinct and disjoint from the $t^2$. Indeed $2t\bmod q$ using $t-2q$ is even and below $q/2$, while the doubled half-indices are odd, and no relevant sum reaches $q$. Row and column scalers do not involve $q>4N$, so the integral determinant is nonzero.

Compare its height with the rank contributions at Wieferich primes in $(N,8N]$. By the prime number theorem and the rank estimate,
$$
 \sum_{\substack{p>3\\3^{p-1}\not\equiv1\bmod p^2}}
       w(p/N)\log p
 \ \ge\ \left(\frac{133}{72}-\frac{11}{6}+o(1)\right)N
 =\left(\frac1{72}+o(1)\right)N .
$$
Since $\max w=1/2$ and $8N=q+O(1)$, the lower bound at such a $q$ is $(1/288-o(1))q/\log q$ ordinary primes up to $q$.

Finally fix $h=1/289$. If $((1-h)X,X]$ contains no base-3 Wieferich prime, it contributes $(h+o(1))X/\log X$ ordinary primes. Otherwise choose one such $q$ there and use the preceding lower bound, which contributes at least $((1-h)/288-o(1))X/\log X$. The two constants agree, proving the first lower bound $1/289$.

## 5. Combining separated scales

Put \(D_X=\#\{p\le X:p>3,\ q_p(3)\ne0\}/(X/\log X)\). For a nonvanishing scale attached to a Wieferich prime \(q\), write the rank weight as \(v(p/q)\), where, up to bounded rounding errors at the endpoints, \(v(t)=w(8t)\). Its three pieces are \(6t-2/3,\ 2t,\ 2(1-t)/3\), with breakpoints \(1/8,\ 1/6,\ 1/4,\ 1\) and zero outside. If two consecutive scales have ratio \(R>9/2\), at most two cones can overlap at a given prime, since the support ratio is \(8\). In the overlap the outer argument \(t\) is at most \(1/R<2/9\), and the inner argument \(Rt\) is greater than \(1/4\). Their sum is bounded by \(3t\le1/2\) for \(t\le1/6\), and by \(2/3-t\le1/2\) otherwise. Thus the combined weight is at most \(1/2\). The bounded changes from replacing \(q/8\) by its rounded matrix parameter contribute only \(o(1)\) in the normalized inequalities.

For fixed target endpoints \(s_0=1>s_1>\cdots\), and a candidate lower bound \(h>0\), seek the greatest Wieferich prime \(q_i\) in each \(((s_i-h)X,s_i X]\). If an interval contains none, it already supplies \(h+o(1)\) ordinary-prime mass. Otherwise the normalized gap is \(g_i=s_i-q_i/X\). In the applications below the endpoints satisfy \((s_{i-1}-h)/s_i>9/2\), even for the smallest permissible outer scale. On the gap \((q_i,s_iX]\) only its immediately preceding cone can contribute, and it contributes at most \(4/9+o(1)\) because the argument is at most \(2/9\). For the first gap there is no preceding cone. The prime number theorem gives ordinary mass \(\sum_i g_i+o(1)\) on the disjoint gaps, uniformly in their endpoints.

## 6. Unconditional low-prime rank raises the bound to 1.67%

Use full $p$ scaling up to $2N/3$ instead of $N/8$. The same height computation, now with $K_0=3/2$, gives $50/27$ as certified by the second assertion in the code above. We can deduct a new valuation contribution at these small primes, regardless of their Fermat quotients.

For $N/32\le p\le2N/3$ the matrix scaled by $p$ on every row and column decomposes modulo $p$ into the residue-square blocks: the offblock denominators $a^2-b^2$ are units, while $J_1$ has pole depth at most one. In a nonzero block with $R$ rows and $C$ columns its rank is at most $\min(R,C)$. Since the whole matrix is square, the rank defect is at least half the sum of $|R-C|$ over the nonzero blocks. As before, zero-residue blocks can be ignored in a lower bound. One shared deletion changes neither difference.

On $1/32\le u=p/N\le1/2$ integrate this defect by admitting the same indices $j\pm y$ in their fixed order. A row-only class $A=1$ increments $R-C$ by $1$ and a column-only class $A=5$ decrements it by $1$. The activation formula in §3 applies to the increments of $|R-C|$ (which may be negative), now with upper cap $1/2$ on $u$ and lower endpoint $1/32$. The normalization is $1/12$ instead of $1/6$, including the extra factor one half. This gives integrated rank loss
$$
 \frac{696586547623787}{27725482155571200}>0.02512 .
$$
For $1/2<u<2/3$ the first three ordered indices $y,1-y,1+y$ are present, and the fourth $2-y$ is optional. In either case $\sum_{P,X_0}|R-C|=8$, directly from their four residues. Here the integrated contribution is $\int_{1/2}^{2/3}u/3\,du=7/216$. An exact certificate for the first range is:

~~~python
from fractions import Fraction as Q

def low_defect(K0):
    total = Q(0)
    for P in (1,5):
        for X0 in (1,3,5):
            d = 0
            for i in range(2*K0):
                j, sign = (i+1)//2, 1 if i % 2 == 0 else -1
                A = (2*j*P+sign*X0) % 6
                old = abs(d)
                d += 1 if A == 1 else -1 if A == 5 else 0
                if j+Q(sign,4) < 2:
                    square = Q(1,8)
                else:
                    square = sign*(Q(1,j)-Q(2,2*j+sign))
                total += (abs(d)-old)*(square-Q(1,2*K0**2))/2
    return total/12

assert low_defect(32) == Q(696586547623787,27725482155571200)
assert low_defect(32) > Q(2512,100000)
~~~

Subtracting the unconditional low contribution before applying the Wieferich-prime weights, the resulting ordinary-prime inequality has right side at least $(\Delta+o(1))N$, with
$$
 \Delta=\frac{133}{72}+0.02512+\frac7{216}-\frac{50}{27}>0.05289.
$$
Now take scales $(1,0.2185,0.0448)$ and $h=0.0167$. Consecutive ratios are again strictly larger than $9/2$. As in §5, if any interval has no Wieferich prime we already obtain the desired mass $h$. Otherwise use the largest Wieferich prime in each interval and its gap $g_i$. Except for $O(1)$ endpoint primes, on the gap $(q_i,s_iX]$ the cone from that scale and the inner cones are zero. At most one outer cone can be nonzero there, and its argument is at most $s_i/(s_{i-1}-h)<2/9$, so its weight is at most $4/9$. The outermost gap has zero weight. The combined weight remains at most $1/2$ elsewhere. Since all primes in the gaps are ordinary, summing the three determinant inequalities gives
$$
 \tfrac12 D_X-\tfrac1{18}\sum_i g_i
     \ \ge\ \frac{\Delta}{8}\sum_i(s_i-g_i)+o(1).
$$
We may use the rational lower value $\Delta=1/36+0.02512$, for which $1/18-\Delta/8>0$. Dropping the remaining nonnegative gap term yields
$$
 D_X\ge \frac{\Delta}4\sum_i s_i+o(1)>0.0167+o(1).
$$
This proves the stated lower density.

## 7. Two low-block symmetries sharpen the density to 1.945%

In the fully scaled range of §6, write $A=jp+\sigma g$ with $0<g<p/2$ an integer and define the signed index $k=\sigma j$ (equivalently $A=|kp+g|$). Put $x=g/p$ and $t=2N/p$. Write $S_\nu(A)$ for $p^\nu J_\nu(A/2)\bmod p$; its terms are exactly the upper and lower poles from the height computation, with weights $(4/l)^\nu$ and $-(2/l)^\nu$ for the respective positive odd $l$. After division of a row by $-2\sigma$, its off-diagonal entry inside a block is
$$
 \frac{S_1(A)-S_1(B)}{k-k'},
$$
where $k'$ is the signed column index. Its diagonal, when present, is $S_2(A)/(-2\sigma)$. The different sign families below have their row and column sets preserved by the indicated involutions.

- If $g\equiv3\bmod6$, then $j$ is even. Within a completed pair $A=jp\pm g$, the pole profiles agree: the lengths $j-x$ and $j+x$ cross neither an eligible upper threshold (a half integer in $A/p$) nor a lower one (an odd integer). Reflection $k\mapsto-k$ therefore negates the normalized block. The center has zero diagonal. If the last completed pair is $j\equiv0,4\bmod6$ with $j\ge4$, the two index counts agree and are odd: in increasing even $j$, the paired color types cycle through column-only, row-only, shared (or the transpose cycle). On the interval $j+x<t<j+2-x$, the block thus has at least one extra lost rank beyond its row–column imbalance.
- If $p\equiv1,\ g\equiv4\bmod6$, the signed indices are odd and the reflection is $k\mapsto-k-2$. For positive odd $k$, the two partners have the same index class modulo $6$ and sizes $k+x$ and $k+2-x$ in $A/p$. The two crossed upper thresholds have odd numerators $2k+1,2k+3$, neither congruent to the required $2k+5\bmod6$. The crossed lower integer $k+1$ is even. Hence both pole profiles are invariant. The fixed center $k=-1$ has zero diagonal, and reflection again negates the normalized block. For odd $j\equiv1,5\bmod6$, $j\ge5$, the interval $j-x<t<j+x$ contains all pairs through positive $k=j-2$ and the center, giving equal odd counts. The same reasoning with the row/column types interchanged applies when $p\equiv5,\ g\equiv2\bmod6$.

In both situations an odd square matrix conjugate to its negative by the row and column involutions has zero determinant: the reversal permutations on the two sides have product of signs $+1$, since the types exchanged between row-only and column-only occur in equal numbers and shared pairs occur on both sides. Therefore each such block gives the additional rank loss asserted above. All intervals used below are contained in $1/32\le u=p/N\le2/3$. Integrate the first kind through $j=60$, and the second through $j=63$. Using $u=2/t$, and the factor $1/6$ for each of the two combined congruence-class families, the extra lower bound is
$$
 \begin{aligned}
 G_1&=\frac13\sum_{\substack{4\le j\le60\\j\equiv0,4\ (6)}}
   \left(\frac1j-\frac1{j+\tfrac12}-\frac1{j+\tfrac32}+\frac1{j+2}\right),\\
 G_2&=\frac13\sum_{\substack{5\le j\le63\\j\equiv1,5\ (6)}}
   \left(\frac1{j-\tfrac12}-\frac2j+\frac1{j+\tfrac12}\right).
 \end{aligned}
$$
For example the first integrand before integration in $x$ is $2((j+x)^{-2}-(j+2-x)^{-2})$. The second uses $2((j-x)^{-2}-(j+x)^{-2})$. The families are disjoint. Exact rational summation gives $G_1+G_2>0.00880458$.

Consequently in §6 we may instead take $\Delta=1/36+0.02512+0.00880458$. Use scales $(1,0.2178,0.044)$ and $h=0.01945$ in its transfer. Both consecutive scale ratios remain strictly greater than $9/2$ even at their worst allowed endpoints. The same weighted-gap inequality gives $\Delta(1+0.2178+0.044)/4>0.01945$, proving the stated bound.

## 8. Choosing the scales recursively

The same gap argument yields the final bound $1983/100000$ with no fixed list of scales. Fix $r>9/2$ and a small constant $\epsilon>0$. Take the greatest Wieferich prime $q_0\le X$ above $\epsilon X$, then the greatest $q_1\le q_0/r$ above $\epsilon X$, and continue until no such prime exists. Set the final missing $q_{J+1}=0$. If there is no $q_0$, the result is immediate. Write $s=\sum_{i=0}^J q_i/X$ and
$$
 g=(1-q_0/X)+\sum_{i=1}^{J+1}(q_{i-1}/r-q_i)/X.
$$
These are lengths of disjoint Wieferich-free gaps, except possibly below $\epsilon X$ in the terminal one. Telescoping gives $s=(1-g)/(1-1/r)$.

Use the rank cones attached to the $q_i$ as before. There are at most $O_r(\log(1/\epsilon))$ of them. Their combined weight is at most $1/2$, since consecutive scale ratios are greater than $9/2$ up to the harmless rounding of $q_i/8$. On the outermost gap it is zero except for bounded endpoint effects. On any other gap at most its immediately preceding cone contributes, and its argument is at most $1/r+o(1)<2/9$, so the gap weight is at most $4/9+o(1)$. With the same rational lower value $\Delta=1/36+0.02512+0.00880458$, the ordinary prime count therefore satisfies
$$
 \frac12 D_X-\frac1{18}g\ \ge\
 \frac{\Delta}{8}\frac{1-g}{1-1/r}-O(\epsilon)+o(1).
$$
The coefficient of $g$ after rearranging is nonnegative. Let $X$ tend to infinity, then $\epsilon\to0$ and $r\downarrow9/2$. This gives $\liminf D_X\ge 9\Delta/28>0.01983$.
