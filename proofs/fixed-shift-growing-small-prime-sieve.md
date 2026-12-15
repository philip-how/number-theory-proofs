# A growing square-divisor sieve around a squarefree anchor

Fix an integer base $b\ge2$ and a nonempty finite menu of positive shifts $c$ coprime to $b$. Suppose $b^{n_0}+c$ is squarefree for every shift at one fixed positive exponent $n_0$. Let
$$
 Y=o\bigl((\log X)^2(\log\log X)^2\bigr).
$$
There are $X^{1-o(1)}$ exponents $X/2<n\le X$ with both properties:
- For each shift, no prime $p\le Y$ divides $b^n+c$ except for the fixed primes dividing its anchor $b^{n_0}+c$. These fixed primes continue to have valuation one.
- For each shift, no ordinary prime $p\le X^{1-o(1)}$ has $p^2\mid b^n+c$. Here ordinary means $p\nmid b$ and $b^{p-1}\not\equiv1\bmod p^2$. The cutoff is a single number depending on $X$ and the fixed menu, not on the selected row.

For example, the anchor for $2^n+3$ is $n_0=1$ and the sole allowed small prime is $5$. The first assertion excludes small Wieferich square witnesses too. A larger Wieferich or ordinary witness can still occur.

## Compressing the tame congruences

By padding $Y$ upward, assume $Y\ge(\log X)^{1.9}$. Set
$$
 g=\frac{Y}{(\log X)^2(\log\log X)^2},\qquad
 y=g^{1/3}\log X,\qquad
 M=\prod_{q\le y}q^{\lfloor\log Y/\log q\rfloor}
$$
where $q$ is prime. Then $\log y\asymp\log\log X$, $Y<y^3$, and $\log M=o(\log X)$: the first and second powers cost at most $2\vartheta(y)$, and higher powers cost $O(Y^{1/3}\log Y)$. Work on $n=n_0+Mk$ in the target interval. The interval of integers $k$ has length $L\asymp X/M$.

For $p\le Y$ with $p\nmid b$, write $t=\operatorname{ord}_p(b)$ and $s=t/(t,M)$. If $s=1$, then $b^n\equiv b^{n_0}\bmod p$. For primes dividing an anchor, $M$ also contains their fixed orders modulo $p^2$ once $X$ is sufficiently large. Thus they keep exactly their prescribed small-prime valuation, and we may omit them from the sieving conditions. If $p\mid b$, none of the shifted values is divisible by $p$.

Every possible tame hit $p\mid b^n+c$ with $s>1$ gives one residue of $k\bmod s$ and satisfies
$$
 p\mid b^{n_0s}-(-c)^s.
$$
The bad residues of $k\bmod s$ may be replaced by the weaker conditions modulo just one of the prime factors of $s$. All of those prime factors exceed $y$, and $s\le Y<y^3$. Thus the labels to which we assign each bad residue have three cases:
1. $s=q$, label $q$;
2. $s=q^2$, label $q$;
3. $s=qr$ for distinct $q>r>y$, label the larger prime $q$.

For each prime label $q$ let $r_q$ be the number of distinct forbidden residues produced across the menu and write $w_q=r_q/q$. We prove
$$
 \max_q w_q=o(1),\qquad
 \Lambda:=\sum_q w_q
 =O\left(\frac{\sqrt Y}{(\log y)^2}+\frac{Y}{y(\log y)^3}
               +\frac{Y}{y^2\log y}\right)+o(1).
 \tag{1}
$$

In the single-factor case the nonzero integer $b^{n_0q}-(-c)^q$ has logarithmic absolute value $O(q)$, and its relevant prime factors exceed $q$. Hence this label receives $O(q/\log y)$ residues. It also receives at most $O(Y/(q\log Y))$ residues for $q\le Y^{3/4}$, by Brun–Titchmarsh for $p\equiv1\bmod q$. This gives a per-label bound $w_q\ll\min(1/\log y,Y/(q^2\log Y))$ in that range. Summing over prime $q$ split at $\sqrt Y$ gives $O(\sqrt Y/(\log y)^2)$. Above $Y^{3/4}$ use $w_q\ll Y/q^2$, which gives the smaller contribution $O(Y^{1/4}/\log Y)$. This is absorbed in the first term of (1). The square-label case gives $w_q\ll Y/q^3$ and the third term of (1).

In the two-distinct-factor case $p=kqr+1$, with $r$ prime and
$$
 k\le \frac{Y}{qy},\qquad y<r\le \min(q,Y/(kq)).
$$
The two-linear-form upper sieve gives $O(f(kq)\min(q,Y/(kq))/\log^2 y)$ choices for each $k$, where $f(v)=\prod_{\ell\mid v,\,\ell>2}(\ell-1)/(\ell-2)$. This estimate is uniform: for an even multiplier, one sieves the two linear forms with two local roots away from primes dividing the multiplier and one there; the standard Selberg upper sieve at a fixed power of the interval length yields the stated singular factor. For an odd multiplier, the target is even for odd $r$ and there are no large prime pairs. Since $\sum_{k\le T} f(k)\ll T$ by expansion over squarefree divisors, splitting at $k=Y/q^2$ and partial summation give
$$
 r_q\ll \frac{Y}{q\log^2 y}(1+\log(q/y)).
$$
The factor $f(q)$ is bounded and has been absorbed. Summing $w_q$ over prime labels via dyadic intervals gives $O(Y/(y\log^3y))$. The maximum in the distinct-factor case is $O(Y/(y^2\log^2y))$; the two other maxima tend to zero as well. Summing over a fixed shift menu changes only the constants. This proves (1), and in particular $\Lambda\log Y=o(\log X)$.

## Many rows survive the small-prime test

Let $\rho=\prod_q(1-w_q)\ge\exp(-2\Lambda)$ for sufficiently large $X$. The CRT gives the expected product main term for simultaneous forbidden conditions at distinct labels, with absolute interval-count error at most $\prod r_q$ in an intersection. Use an odd lower Bonferroni truncation of depth $R=O(\Lambda+\log\log X)$, with a sufficiently large implied constant. By the elementary symmetric sum bound $e_j(w)\le\Lambda^j/j!$, the missing main-term tail is at most $\rho/4$. The sum of the absolute CRT errors is at most $(1+\sum r_q)^{O(R)}=X^{o(1)}$: each prime and shift contributes at most one forbidden residue, so $\sum r_q=O(Y)$. Thus at least $(3/4)L\rho-X^{o(1)}$ rows survive, a quantity of order $X^{1-o(1)}$.

## Keeping a nearly linear ordinary cutoff

For an ordinary prime $p>Y$, the period modulo $p^2$ is $pt$. Since $p\nmid M$, an actual square hit would select one $k$ class modulo $ps$. When this class is intersected with the small-prime sieve, a label $q$ dividing $s$ either makes the class impossible, or drops one factor $(1-w_q)$ from the sieve product; no label equals $p$. The inflated product is at most
$$
 \rho\prod_{q\mid s}(1-w_q)^{-1}\le \rho\,s^\zeta,\qquad
 \zeta=O(1/\log y).
$$
Use the corresponding even upper Bonferroni truncation: its errors are bounded by the same $X^{o(1)}$, uniformly in the imposed residue class modulo $ps$. Thus the number of already surviving rows with such a square hit is
$$
 O(L\rho\,s^\zeta/(ps))+X^{o(1)}. \tag{2}
$$

For primes in a dyadic interval $[P,2P]$ and $s\in[S,2S]$, the number of eligible primes is
$$
 O\left(\frac{\min(P,S^2)}{\log P}\right).
$$
Indeed they divide the product of the nonzero integers $b^{n_0s}-(-c)^s$ for those $s$, whose logarithmic absolute value is $O(S^2)$, and there are only $O(P/\log P)$ primes in the interval. Summing the weight $1/(ps^{1-\zeta})$, first on either side of $S=\sqrt P$ and then over $P>Y$, gives
$$
 O\left(Y^{-(1-\zeta)/2}/\log Y\right)=o(1).
$$
Apply (2) for $p\le X^{1/4}$: its summed main term is $o(L\rho)$ and the summed absolute error is $X^{1/4+o(1)}=o(L\rho)$. For larger primes the unrestricted progression count is at most $L/(ps)+1$ per hit class. The same eligible-prime bound with $\zeta=0$ makes the sum of these main terms $o(L\rho)$, since $\rho=X^{-o(1)}$. The floors cost $O(\pi(Z))=o(L\rho)$ if
$$
 Z=\frac{X}{M\,e^{3\Lambda}(\log X)^2}=X^{1-o(1)}.
$$
This leaves order $L\rho=X^{1-o(1)}$ rows with both claimed properties.

### A fixed-constant version

For any fixed $\eta>0$, one can instead take $Y=c_\eta(\log X)^2(\log\log X)^2$ for a sufficiently small constant $c_\eta>0$, retain at least $X^{1-\eta}$ exponents, and exclude ordinary squares through $X^{1-\eta}$ on those exponents. To check this, use the same choices with $g=c_\eta$ fixed. Then
$$
 \log M\le (2+o(1))c_\eta^{1/3}\log X,\qquad
 \Lambda\log Y=O((c_\eta^{1/2}+c_\eta^{2/3})\log X),
$$
and the maximum $w_q$ in the double-label case is $O(c_\eta^{1/3})$. Thus $\rho=X^{-o(1)}$ as before, while the accumulated CRT error is $X^{O(c_\eta^{1/2}+c_\eta^{2/3})}$ rather than $X^{o(1)}$. Choose $c_\eta$ small enough that the error after summing over $p\le X^{1/4}$ is negligible and $M\le X^{\eta/2}$ for large $X$. The same argument then gives both fixed-constant claims.

### Uniformity in short exponent intervals

For any fixed $0<\sigma<1$, the integer construction works in every subinterval of $(X/2,X]$ of length at least $X^\sigma$. If its length is $H$, it retains $H X^{-o(1)}$ integer rows, with the same $Y$ cutoff and with ordinary cutoff $H X^{-o(1)}$. Indeed the CRT errors are absolute and independent of the interval location, while $L\asymp H/M$. In the moderate-prime step use $p\le X^{\sigma/4}$ instead of $X^{1/4}$; in the floor bound take $Z=H/(M e^{3\Lambda}(\log X)^2)$. The rest of the proof is unchanged. In particular the small-prime-only construction needs merely length $X^{o(1)}$: an interval of length at least $C M E/\rho$ suffices, with $E$ a bound for the CRT errors and $C$ a fixed sufficiently large constant.

## A prime-exponent version

When $n_0=1$, there is a prime-exponent version for any
$$
 Y=o\bigl((\log\log X)^2(\log\log\log X)^2\bigr).
$$
There are $X/(\log X)^{1+o(1)}$ prime exponents in $(X/2,X]$ satisfying the small-prime conclusion and avoiding ordinary squares through a cutoff $X/(\log X)^{o(1)}$. The small-prime bound is weaker than for unrestricted integer exponents.

For the small sieve, use the parameters of the integer proof with auxiliary scale $\log X$ in place of $X$. Then $M$ and all CRT products of at most $R+1$ labels are $(\log X)^{o(1)}$, where $R$ is the truncation depth. The number of residue classes in the truncated sum is also $(\log X)^{o(1)}$, by the same bound with $\sum r_q$. Translate the forbidden classes of $k$ into classes of $n\bmod q$; discard the class zero when it occurs, since a prime $n$ under consideration is larger than $Y$. Let $w_q^*$ be the number of remaining forbidden classes divided by $q-1$, and use $\rho^*=\prod_q(1-w_q^*)=(\log X)^{-o(1)}$. The estimates for $\Lambda$ also hold for $\sum_q w_q^*$, up to harmless constants. The anchor progression $n\equiv1\bmod M$ is a reduced class. By the Siegel–Walfisz theorem and Bonferroni, after the small sieve at least a fixed positive multiple of
$$
 B_X=\frac{(\pi(X)-\pi(X/2))\rho^*}{\varphi(M)}
$$
prime rows survive. The total error is negligible because both the moduli and the numbers of classes are polylogarithmic, and the logarithmic saving in Siegel–Walfisz can be chosen arbitrarily large.

For an eligible ordinary prime $Y<p\le X^{1/5}$, a square hit imposes one class modulo $Q_p=Mps$. If it is not reduced there are no relevant prime rows. Otherwise, apply the upper Bonferroni truncation to the compatible classes as in (2), omitting the constraints with $q\mid s$ after checking compatibility. The combined moduli are $Q_p d$, with $d$ a product of distinct labels coprime to $Q_p$, so they are at most $X^{2/5}(\log X)^{o(1)}$. For a fixed combined modulus $Q$, there are at most $\omega(Q)$ choices of $p$ since $p\mid Q$, and for each choice of $p$, the product $d=Q/Q_p$ is determined. Its residue-class multiplicity is $(\log X)^{o(1)}$. The total weighted prime-counting error over all these moduli and classes is $o(B_X)$ by Bombieri–Vinogradov with sufficiently large logarithmic saving, using the maximum error over reduced classes and over the two interval endpoints.

The main term for a single eligible prime, relative to $B_X$, is
$$
 O\left(\frac{s^\zeta}{(p-1)\varphi(s)}\right),
 \qquad \zeta=O(1/\log y),
$$
since $\varphi(M)/\varphi(Mps)\le1/((p-1)\varphi(s))$ and omitting compatible fixed labels inflates the sieve product by at most $s^\zeta$. The eligible-prime count in the integer proof, with $\varphi(s)\gg s/\log\log(3s)$, makes the sum of these main terms $o(B_X)$.

For $p>X^{1/5}$ use the integer progression bound $O(X/(Mps)+1)$; it also bounds the prime rows. The summable eligible weights show that the summed $X/(Mps)$ term is $o(B_X)$. Take $Z=\epsilon X\rho^*/\varphi(M)$ for a sufficiently small fixed $\epsilon>0$. Then the remaining floors through $p\le Z$ remove at most $O(\pi(Z))=O(\epsilon B_X)$ rows, with the finite menu size included in the constant. This proves the asserted joint cutoffs for the surviving prime exponents.
