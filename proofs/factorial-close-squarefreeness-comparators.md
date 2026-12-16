# Two factorial-close sequences with opposite squarefreeness behavior

*AI-assisted elementary comparison result for the fixed-shift factorial questions discussed in [van Doorn–Tao, §1.6](https://arxiv.org/html/2512.01087v2#S1.SS6). It makes no claim about square factors of the actual \(n!+c\).*

**Theorem.** Put \(m=\lfloor n/2\rfloor\). There are increasing integer sequences \(u_n,v_n\), both divisible by \(m!\) and both in
\[
 [\,n!,\, (1+2^{-n/4})n!\,],
\]
with the following opposite properties:

1. For every fixed nonzero integer \(c\) with \(|c|\) squarefree, \(u_n+c\) is squarefree for all sufficiently large \(n\). For fixed \(c\) with \(|c|\) not squarefree, \(u_n+c\) is not squarefree for all sufficiently large \(n\).
2. For every fixed nonzero integer \(c\), for all sufficiently large \(n\) there is a prime \(p\in(m,2m]\) with \(v_p(v_n+c)=2\).

All shifts are positive after adding the sequence terms for sufficiently large \(n\), so ordinary positive-integer squarefreeness applies. In particular, even this relative proximity to \(n!\), together with a growing common factorial divisor, does not determine whether fixed shifts have infinitely many nonsquarefree terms.

## 1. The available interval

Let \(X=n!\), \(D=m!\), and restrict the multiplier \(t\) to the real interval
\[
 I=[X/D,\ X/D+L],\qquad L=2^{-n/4}X/D.
\]
It contains \(L+O(1)\) integers. The central binomial-coefficient bound (or Stirling's formula) gives \(D/\sqrt X=O(n^{1/4}2^{-n/2})\), for even or odd \(n\). Thus
\[
 m\sqrt X/L=O(n^{5/4}2^{-n/4})=o(1),\qquad
 \log L=(\tfrac12+o(1))n\log n.
\]
Every integer \(t\in I\) produces \(Dt\) in the asserted interval, and these intervals are disjoint and in order for consecutive \(n\).

## 2. Simultaneously squarefree shifts

For all squarefree \(0<|c|\le m\), exclude any \(t\) for which \(p^2\mid Dt+c\), as follows.

- If \(p\le m/2\), then \(p^2\mid D\) and \(p^2\nmid c\), so there is no exclusion.
- If \(m/2<p\le m\), then \(v_p(D)=1\). Only \(c=\pm p\) can matter, and each of these excludes one class of \(t\bmod p\). The total loss over this range is \(O(L/\log m+m)\), using \(\sum_{m/2<p\le m}1/p\ll1/\log m\).
- If \(p>m\), then \(D\) is invertible modulo \(p^2\) and there is one excluded class per shift, at most \(2m\) classes. A witness satisfies \(p\le\sqrt{2X}\) for large \(n\), since \(0<Dt+c\le 2X\). Consequently the loss here is
\[
 O\!\left(mL\sum_{p>m}\frac1{p^2}+m\sqrt X\right)
 =O(L/\log m+m\sqrt X),
\]
where \(\sum_{p>m}p^{-2}\ll1/(m\log m)\) follows from the Chebyshev prime counting bound by dyadic summation.

The losses sum to \(o(L)\). Choose any surviving integer \(t\) and put \(u_n=Dt\). Every fixed squarefree shift is eventually among the protected shifts. For a fixed nonsquarefree \(c\), a prime square dividing \(c\) eventually divides \(D\), so it always divides \(u_n+c\) thereafter.

## 3. Simultaneously nonsquarefree shifts

Let \(K=\lfloor m/(10\log m)\rfloor\). For \(n\) large, the prime number theorem supplies at least \(2K\) distinct primes \(p_c\in(m,2m]\), one for each integer \(0<|c|\le K\). Since \(p_c\nmid D\), impose the class
\[
 Dt+c\equiv p_c^2\pmod{p_c^3}.
\]
The Chinese remainder theorem gives one class for \(t\) modulo \(M=\prod_{0<|c|\le K}p_c^3\). Here \(\log M\le 6K\log(2m)=O(n)\), whereas \(\log L\sim\tfrac12n\log n\); hence \(I\) contains an integer in that class. Take \(v_n=Dt\). The congruence forces valuation exactly two for all these shifts simultaneously, and \(K\to\infty\). For finitely many small \(n\), both sequences can simply use \(n!\).

## 4. Why a fixed-prime orbit does not transfer to factorials

For an odd prime \(p\), define the \(p\)-depleted factorial
\[
 F_p(a)=\prod_{\substack{1\le k\le a\\p\nmid k}}k,\qquad
 W_p=\frac{(p-1)!+1}{p},\qquad H_r=\sum_{k=1}^r k^{-1}\pmod p.
\]
For \(0\le r<p\) and \(j\ge0\) an exact congruence is
\[
 F_p(pj+r)\equiv (-1)^j r!\bigl(1+pj(H_r-W_p)\bigr)\pmod{p^2}.
\]
Indeed each complete block \(\prod_{k=1}^{p-1}(ap+k)\) is \((p-1)!\pmod{p^2}\), because \(H_{p-1}=0\pmod p\); the final block contributes \(r!(1+pjH_r)\), and \(((p-1)!)^j\equiv(-1)^j(1-pjW_p)\pmod{p^2}\). Hence if a chosen parity gives \((-1)^j r!\equiv -c\pmod p\) and \(H_r\ne W_p\pmod p\), varying \(j\) with that parity reaches every lift of the residue modulo \(p^2\). For the actual \(a!\), however, \(p\nmid c\) requires \(a<p\): the only available block is \(j=0\). The unit orbit in the depleted product therefore gives no such orbit in the original sequence.

One exact observation in the varying-shift direction is that every prime \(p\ge5\), used as a squarefree shift \(c=p\), gives three distinct rows with \(p^2\mid a!+p\), namely \(a=p,p+1,2p-2\). For \(a=p+r<2p\), \(a!/p=F_p(p+r)\equiv-r!\pmod p\), and the required \(r=0,1,p-2\) have \(r!\equiv1\pmod p\). Also
\[
 \frac{p!+p}{p^2}=W_p,\qquad
 \frac{(p+1)!+p}{p^2}=(p+1)W_p-1,
\]
so at least one of the first two rows has valuation exactly two. These are finitely many witnesses for each changing shift, not recurrence of square divisibility for any one fixed shift.


## 5. Agreement with \(n!\) at every small prime to growing depth

Both comparison sequences can in fact be chosen to satisfy the following stronger conditions, with the same relative interval as in the theorem:
\[
 m_n!\mid u_n,v_n,\qquad m_n/n\to 2/3,\qquad
 u_n\equiv v_n\equiv n!\pmod{p^{k_n}}\quad(p\le n),
 \qquad k_n=\lfloor\sqrt{\log n}\rfloor .
\]
For every \(p\le\exp(\sqrt{\log n})\) the congruences can be imposed even modulo \(p^{v_p(n!)+k_n}\), matching the exact valuation and the first \(k_n\) digits of the unit. The squarefree comparison preserves the entire higher-valuation profile of each fixed \(|c|\): the quotient \((u_n+c)/|c|\) is eventually squarefree and coprime to \(c\). The nonsquarefree comparison has a prime in \((n,2n]\) of exact growing valuation \(\lfloor\log n\rfloor\) for each fixed shift.

For large \(n\) take \(m_n=\lfloor 2n/3-3n/\sqrt{\log n}\rfloor\), \(X=n!\), and
\[
 D=m_n!\prod_{p\le n}p^{k_n}\prod_{p\le z} p^{v_p(n!)-v_p(m_n!)},\qquad z=\exp(\sqrt{\log n}),
 a=X+Dt,\quad 0\le t\le L=2^{-n/4}X/D .
\]
Stirling's formula and the prime number theorem show that the first two factors contribute at most \((2/3)\log X-(2-o(1))n\sqrt{\log n}\) to \(\log D\). By Legendre's formula the last factor contributes at most \((n-m_n)\sum_{p\le z}(\log p)/(p-1)+O(z\log n)=(1/3+o(1))n\sqrt{\log n}\). Thus \(D\le X^{2/3}\exp(-n\sqrt{\log n})\) for large \(n\). In particular, with \(Z=X^{1/3}\), one has \(L/Z\ge\exp((1-o(1))n\sqrt{\log n})\) and \(\log L\sim (n\log n)/3\). The desired factorial divisibility and all displayed congruences hold for every choice of \(t\).

For every \(0<|c|\le n/3\), protect \(B=(a+c)/|c|\) against square divisors. The integer \(X/|c|\) is divisible by every prime \(p\le n\): if \(p\mid c\), every power \(p^j\) through \(v_p(c)\) is at most \(n/3\), hence contributes at least three in Legendre's formula. Also \(q_c=D/|c|\) contains every prime \(p\le n\), since \(|c|\mid m_n!\). Therefore \(B\equiv X/|c|+\operatorname{sgn}(c)\bmod q_c\) is a unit at every such prime. For primes \(n<p\le Z\), at most one \(t\bmod p^2\) is excluded per quotient; the total loss is \(O(L/\log n+n Z)\).

For \(p>Z\) write \((a+c)/|c|=d p^2\), with \(d\le 2X/(|c|Z^2)\). The quotient by \(|c|\) is integral, since \(|c|\mid X,D\). It belongs to the fixed class \(b_c=(X+c)/|c|\bmod q_c\), where \(q_c=D/|c|\). The class \(b_c\) is a unit by the preceding argument. Thus \(d p^2\equiv b_c\pmod{q_c}\) forces \(p\) into at most \(2^{\omega(q_c)+1}\) classes modulo \(q_c\) for each \(d\). As \(p\le\sqrt{2X/(|c|d)}\), summing these bounds over \(d\) costs
\[
 \ll 2^{\omega(q_c)+1}\left(\frac{X}{DZ}
                         +\frac{X}{|c|Z^2}\right)
\]
for each \(c\). Each pair \((p,d)\) accounts for at most one integer \(t\). Since \(2^{\omega(q_c)+1}\le\exp(O(n/\log n))\), even after summing over all the shifts this loss is \(o(L)\), by the above estimates for \(L,D,Z\). The earlier medium-prime loss is also \(o(L)\), so some \(t\) protects every quotient in the menu. Each quotient is also coprime to \(c\), since all primes dividing \(c\) are at most \(n\).

For the opposite construction let \(r_n=\lfloor\log n\rfloor\). For each shift with \(0<|c|\le n/(10\log n)\) choose a distinct prime \(p_c\in(n,2n]\). These are prime to \(D\). The exact-depth constraints \(X+Dt+c\equiv p_c^{r_n}\bmod p_c^{r_n+1}\) have product modulus of logarithm at most \((1/5+o(1))n\log n\), whereas \(\log L\sim n\log n/3\). The interval therefore contains a simultaneous solution. This strengthened version still concerns comparison sequences only: it isolates how much information about the exact factorial is lost by working only with finitely truncated local congruences, even when the truncation depths grow.


## 6. An analytic version beyond three quarters

The smooth-modulus estimate of [Mangerel, Theorem 1.5 and §6.3](https://doi.org/10.1017/fms.2021.67) allows the factorial divisor in §5 to be increased to \(m_n!=\lfloor\alpha n\rfloor!\) for some fixed \(\alpha>3/4\). Choose \(\alpha<4/5\) and strictly inside the range \(3/4+\lambda\) of the power-saving estimate for ultrasmooth moduli in §6.3. Keep the other factors in \(D\) and the interval for \(t\) unchanged. Then \(D=X^{\alpha+o(1)}\) and every prime-power factor of \(D\) is \(X^{o(1)}\); for the latter, Legendre's formula bounds \(v_p(n!)\log p=O(n)\) uniformly. The same is true of \(q_c=D/|c|\).

For each \(0<|c|\le n/3\), the numbers \(B=(X+Dt+c)/|c|\) occupy one unit class modulo \(q_c\) in an interval of relative length \(X^{-o(1)}\) at size \(X^{1-o(1)}\). Apply the power-saving ultrasmooth-modulus estimate at both endpoints. Expanding the squarefree and coprimality indicators by Möbius inversion in its main term gives \(L\prod_{p\nmid q_c}(1-p^{-2})\), with additional error \(O(\sqrt{X/|c|}\,2^{\omega(q_c)}/\phi(q_c))\). This is \(L X^{-1/2+o(1)}\). The progression estimate contributes \(L X^{-\delta_0+o(1)}\) for some fixed \(\delta_0>0\), uniformly over these shifts, because the interval is only subpolynomially short relative to its endpoint. Since \(q_c\) contains all primes through \(n\), the main term's proportion lost to squares is \(O(1/(n\log n))\). Summing over all shifts still leaves a survivor. The opposite construction remains valid as \(\log L\sim(1-\alpha)n\log n>(1/5)n\log n\), larger than the required CRT modulus bound.

Neither comparison has the exact factorial recurrence. Indeed if a positive integer sequence \(w_n\) in the displayed relative interval also satisfied \(w_n\mid w_{n+1}\) eventually, its integer ratio would be
\[
 w_{n+1}/w_n=n+1+O(n2^{-n/4})=n+1
\]
eventually. Then \(w_n/n!\) would eventually be constant, and proximity forces that constant to be one.


The same analytic argument gives a tradeoff between the factorial divisor and the range of exactly matched local units. For fixed \(0<\alpha,\gamma<1\) and \(\rho\ge0\), put \(m=\lfloor\alpha n\rfloor\), \(z=n^\gamma\), and \(k_n=\lfloor\rho\log n\rfloor+\lfloor\sqrt{\log n}\rfloor\) in the definition of \(D\) in §5. By Legendre's formula and prime Mertens,
\[
 \frac{\log D}{\log(n!)}=\alpha+(1-\alpha)\gamma+\rho+o(1).
\]
Each prime-power factor still has size \(X^{o(1)}\). Whenever the expression on the right without \(o(1)\) is below the fixed ultrasmooth exponent allowed by Mangerel, both opposite behaviors follow with these parameters (using shifts \(|c|\le\min(m,n/3)\)). In the nonsquarefree comparison, choose the exact-depth coefficient small enough that the logarithmic CRT modulus remains below \(\log L\). In particular one can match the true factorial valuations and growing precision of their normalized units all the way to a polynomial range \(p\le n^\gamma\), along with a growing depth of congruence at every \(p\le n\), without determining the fixed-shift squarefreeness behavior.


## Exact factorial recurrence except at logarithmically many indices

The opposite behavior can persist even if both comparison sequences satisfy $a_{n+1}=(n+1)a_n$ at all but $O(\log Y)$ indices $n\le Y$. They still lie in the interval $[n!,(1+2^{-n/4})n!]$ and agree with $n!$ modulo $p^2$ at every $p\le n$. One sequence has $a_n+c$ eventually squarefree for each fixed squarefree $|c|$; the other has infinitely many rows with a prime divisor at exact depth tending to infinity for each fixed nonzero $c$. The growing-depth congruences are preserved for primes **up to the start of the block**, not necessarily to its end.

Partition the indices into geometric blocks $[N,E]$, $E=\lfloor4N/3\rfloor$, with the next block starting at $E+1$. Write $X=N!$, $P_j=(N+j)!/X$, $C=k=\lfloor\sqrt{\log N}\rfloor$, and put
$$
 D=\lfloor N/2\rfloor!\prod_{p\le N}p^k\prod_{N<p\le E}p,\qquad
 a_{N+j}=P_j(X+Dt),\qquad 0\le t\le L=2^{-E/4}X/D .
$$
Then $L=X^{1/2-o(1)}$ and every such block obeys the exact recurrence internally. Relative proximity follows from the definition of $L$; the block has the common divisor $\lfloor N/2\rfloor!$. For $p\le N$ the agreement is modulo $p^k$. For $N<p\le n=N+j$, the extra factor $p\mid P_j$ combines with the factor in $D$ to give agreement modulo $p^2$. The intervals for different $n$ are disjoint and increasing.

For the positive comparator first pre-sieve each entering prime $N<p\le E$ at its early rows $n<p$. For a fixed $|c|\le C$ only rows with $p\mid n!+c$ need protection. There are $O(N^{2/3})$ such rows: matching adjacent rows in a fibre with gap $h\le H$ give roots of the degree-$h$ polynomial $\prod_{i=1}^h(Z+i)-1$ modulo $p$, for a total of $O(H^2)$; larger gaps account for $O(N/H)$. Take $H$ of order $N^{1/3}$. At an early row with a hit modulo $p$, $v_p(P_jD)=1$ and the square test forbids exactly one residue of $t\bmod p$. The entire menu forbids at most $O(CN^{2/3})<p$ residues at this prime. Choose one surviving class for every entering prime and combine to $t=t_0+Qz$ by CRT, with $Q=\prod_{N<p\le E}p=\exp(O(N))$. There are $L'=L/Q+O(1)=X^{1/2-o(1)}$ available values of $z$.

At each pair $(n,c)$ put $X_j=P_jX$, and let $b$ be the product of the primes $n<p\le E$ dividing $n!+c$. The CRT makes their depth exactly one. The normalized value $B=(a_n+c)/(|c|b)$ is a unit in its fixed residue class modulo $q=P_jDQ/(|c|b)$. Indeed, $q$ contains every prime at most $E$. At $p\le n$ dividing $c$, the factorial has strictly larger valuation than $c$ and the congruence preserves that valuation of the shift; at other $p\le n$ there is no first hit. At $n<p\le E$ removal of $b$ removes exactly the possible factors. Positivity of $B$ is automatic for large $N$.

For $E<p\le Z_j=X_j^{1/3}$ the loss at each pair is at most $O(L'\sum_{p>E}p^{-2}+Z_j)$, since $q$ is prime to $p$. For larger $p$ write $B=d p^2\le Y_j=2X_j/(|c|b)$. For each $d\le Y_j/Z_j^2$, the congruence for $p^2$ is a unit class modulo $q$ and hence has at most $2^{\omega(q)+1}$ roots. Sum the count in these classes over $p\le\sqrt{Y_j/d}$ to bound this loss by
$$
 \exp(O(N/\log N))\bigl(Y_j/Z_j^2+Y_j/(qZ_j)\bigr).
$$
Use $X_j\le X^{4/3+o(1)}$, $Y_j/q=2X/(DQ)$, and $Z_j\le X^{4/9+o(1)}$. Over $O(NC)$ row–shift pairs all terms except the reciprocal-square main loss are power-saving relative to $L'$; for $Y_j/(qZ_j)$ use also $Z_j\ge X^{1/3}$. The reciprocal-square loss sums to $O(CL'/\log N)=o(L')$. A surviving $z$ yields squarefree $a_n+c$ for every squarefree $|c|\le C$. More generally the normalized value after removing $|c|$ is squarefree and prime to $c$ for this menu.

For the negative comparator use the original $t$-interval. At $n=N$ assign distinct primes $p_c\in(E,2E]$ to all $0<|c|\le C$ and require $a_N+c\equiv p_c^r\bmod p_c^{r+1}$, $r=\lfloor\log N\rfloor$. They are coprime to $D$ and the joint CRT modulus has logarithm $O((\log N)^{5/2})=o(\log L)$. Every fixed shift is eventually covered at all block starts. There are only $O(\log Y)$ block boundaries up to $Y$. This recurrence-preserving comparator strengthens the limitations of local data, but it does not show either behavior for exact factorials. If consecutive divisibility holds eventually at *every* index in the same proximity interval, the ratio is an integer within $o(1)$ of $n+1$, so it is exactly $n+1$; proximity then forces the actual factorial sequence eventually.


### Full local depth: the exceptional Wilson digits dictate some resets

There is a second tradeoff. Both sequences can have agreement modulo $p^{k(n)}$ at **every** prime $p\le n$, with $k(n)\to\infty$, and retain opposite behavior on **every sufficiently large row** for each fixed squarefree shift. The number of recurrence breaks up to $Y$ can be bounded by
$$
 O\!\left(Y^{2/3}(\log Y)^{1/6}\right)
 +\#\{p\le Y: W_p\equiv0\text{ or }1\bmod p\}+O(1).
 \tag{6}
$$
If the positive comparator need not protect $c=\pm1$, the Wilson-digit term is not required. For a positive comparator protecting both of those shifts, with full local depth at least 3, the Wilson-digit count is also a lower bound up to finitely many initial primes.

To construct the blocks, subdivide each dyadic range of size $M$ into intervals of length at most $H=\lfloor M^{1/3}(\log M)^{-1/6}\rfloor$. Use the shift menu $0<|c|\le C=\lfloor\sqrt{\log M}\rfloor$ and mark a prime $p$ as an additional block start if $p^2\mid n!+c$ at an earlier row in its coarse block for a squarefree menu shift meant to be protected. With $h=p-1-n\ge0$, Wilson gives
$$
 p\mid c h!-(-1)^h .
$$
The only zero integers here occur at $(h,c)=(0,1),(1,-1)$, where the square conditions are precisely $W_p=0,1\bmod p$ respectively. For all nonzero integers in this list, the count of their prime divisors in the dyadic range is bounded by the total log of their absolute values divided by $\log M$. Summing over $h<H$ and the menu costs $O(CH^2\log(2H)/\log M)=O(CH^2)$. Together with $O(M/H)$ coarse blocks, this proves (6) on summation over dyadic ranges. Each exceptional Wilson-digit prime creates at most one cut.

On a resulting block $[N,E]$ use $X=N!$, $P_j=(N+j)!/X$ as above and now $D=\lfloor N/2\rfloor!\prod_{p\le E}p^k$ with $k=\lfloor\sqrt{\log M}\rfloor$. The interval $0\le t\le 2^{-E/4}X/D$ still has length $X^{1/2-o(1)}$. The full local agreement is immediate because $D$ has depth $k$ for every $p$ in the block's local range. Early $n<p\le E$ are locked to the actual factorial residue, but the marked cuts ensure they have no square hit for any protected shift. Remove their exact-once factors $b$ as in the previous construction, now using $q=P_jD/(|c|b)$ instead of $P_jDQ/(|c|b)$. The same two-range sieve works, with $E=N+O(H)$ and even fewer pairs. For the negative comparator, assign distinct primes in $(E,2E]$ to **all** pairs $(n,c)$ in the block and impose valuation exactly $\lfloor\log N\rfloor$ at the associated prime. There are $O(HC)=o(N/\log N)$ pairs, each assigned prime is coprime to $P_jD$, and the logarithm of the joint CRT modulus is $O(HC(\log N)^2)=o(\log X)$.

For the lower bound, if $W_p=0\bmod p$ and the recurrence was exact from $p-1$ to $p$, then $a_p\equiv p!\bmod p^3$ implies $a_{p-1}\equiv(p-1)!\bmod p^2$, so $p^2\mid a_{p-1}+1$. If $W_p=1\bmod p$, the two consecutive steps from $p-2$ to $p$ would similarly force $a_{p-2}\equiv(p-2)!\bmod p^2$, so $p^2\mid a_{p-2}-1$. Thus each sufficiently large prime in the count requires at least one break at $p-2$ or $p-1$, and those pairs of indices are disjoint for distinct odd primes. This is a statement about allowable comparator resets, not an upper bound for the actual Wilson digits.


More generally, the square hits define the exact local reset condition for the positive comparison. For a squarefree menu shift, any actual witness $p^2\mid n!+c$ with $p>n$ gives the integer interval $[n,p-1]$ of possible recurrence breaks. If a full-depth comparator stayed exact on all those steps, its agreement at index $p$ modulo $p^3$ would give agreement at $n$ modulo $p^2$: the propagation factor from $n$ to $p$ contains $p$ exactly once. Thus a reset must meet each witness interval whose initial row is to be protected. Conversely, take any set of resets meeting those intervals and subdivide further to keep the block ratio at most $4/3$. Within a block there is then no locked early square witness: any $n<p\le E$ with a square would have an unhit interval. The same unit-quotient sieve constructs the positive comparator on the remaining blocks, for the menu of size $O(\sqrt{\log N})$. In a fixed finite window the smallest number of points that meet all the integer intervals equals the largest number of pairwise disjoint intervals (greedily choose successive earliest right endpoints). This isolates the actual interval obstruction; it does not bound its size.


### The depleted orbit lifts at every depth

The distinction in Section 4 continues at all depths. For $p\ge5$, $h\ge1$, and $L=2p^{h-1}$ one has
$$
 \frac{F_p(p(j+L)+r)}{F_p(pj+r)}
 \equiv1+2p^h(H_r-W_p)\pmod{p^{h+1}}
 \qquad(0\le r<p).
$$
To prove it write $B(a)=\prod_{k=1}^{p-1}(1+ap/k)$ for the normalized complete-block factor. All its nonconstant coefficients are divisible by $p^3$: the first uses $\sum k^{-1}=0\bmod p^2$ by pairing $k,p-k$ and $\sum k^{-2}=0\bmod p$, the second uses the same square sum, and higher ones have $p^3$ from their degree. The product of $B(a)$ over any $p$ consecutive integers is $1\bmod p^4$, because only the polynomial correction of degree at most three can contribute and its sum over a full period is zero modulo $p$. Inductively, suppose the product over any $p^t$ consecutive integers is $1\bmod p^{t+3}$. Group the next block into its $p$ translates by $i p^t$. Taylor expansion
$$
 B(a+i p^t)\equiv B(a)+i p^t B'(a)\pmod{p^{t+4}}
$$
is valid for $t\ge1$ since higher terms have depth at least $2t+3$. In the product over translates the first-order term vanishes because $\sum_{i=0}^{p-1}i=0\bmod p$, and the old product raised to the $p$-th power is $1\bmod p^{t+4}$. Thus the normalized factors over length $L$ are $1\bmod p^{h+2}$. The unnormalized factor $((p-1)!)^L$ gives $1-2p^hW_p$, and the short tail ratio gives $1+2p^hH_r$, both at the required depth.

When $H_r\ne W_p\bmod p$, at each stage the $p$ lifts of the current $j$-class in a fixed parity give all $p$ possible deeper residues. In particular for a target $-c=\pm1$, choose $r=0$ or $1$ to make the derivative nonzero (their harmonic sums are $0$ and $1$), then choose parity for the target sign. There are infinitely many positive depleted indices attaining every fixed exact depth, for every $p\ge5$. For ordinary $n!$ and $p\nmid c$, the restriction $n<p$ removes all but the initial $j=0$ block, so the lifted orbit cannot supply recurring witnesses in the original factorial sequence.
