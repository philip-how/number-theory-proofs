# Thin moving bands for large square and higher-power divisors

*AI-assisted note on actual witnesses, related to [Erdős #1102](https://www.erdosproblems.com/1102).*

Fix integers $a\ge2$, $c\ne0$, and $e\ge2$. Let $1<\gamma\le a^{1/e}$, with $\gamma^d\in\mathbb Q$ for some fixed positive integer $d$, and put $\eta=\log_a\gamma$. Let $w(n)$ be a positive nondecreasing function tending to infinity and set $W_n=\min(w(n),n)$. For each $n$ allow any positive rational $g$ with $\log_a H(g)\le b_n$, where $H(g)$ is the maximum of its reduced numerator and denominator and $b_n=o(W_n)$. Fix $\lambda>0$.

Count rows $n\le X$ admitting a positive integer $p$ (not necessarily prime) with $p^e\mid a^n+c$ in one of the bands
$$
 \left|p-\lambda g\gamma^n\right|
       \le a^{((e+1)\eta-1)n-w(n)}.
$$
The count is
$$
 O\!\left(\log(2X)+\sum_{2^j\le X}\frac{2^j}{W_{2^j}}\right).
$$
As usual the sum may start after any fixed initial range, and the constant may depend on fixed parameters and the sequences bounding the band. In particular, for $w(n)=n^\alpha$ with $0<\alpha<1$ there are $O(X^{1-\alpha})$ rows, and for $w(n)\asymp n$ only $O(\log X)$. For $w(n)=(\log n)^B$ with fixed $B>1$, the exceptional rows are negligible even relative to the prime rows. The choice of rational perturbation $g$ may vary from row to row and is not fixed in advance.

For example, for $2^n+3$ at square depth and any rational $\eta\in(1/3,1/2]$, this restricts actual square-root divisors in bands about $\lambda 2^{\eta n}$, or about a fixed power of $n$ times that center. The result does not address divisors outside these bands.

## Proof

Take consecutive qualifying rows $n<m=n+h$ within one residue class modulo $d$, with chosen roots $p,q$ and rational perturbations $g_n,g_m$. It is enough to rule out a pair with $W_m\le2W_n$ and $h\le c_0 W_n$, for a sufficiently small fixed $c_0>0$. Write
$$
 A=\frac{a^n+c}{p^e},\qquad B=\frac{a^m+c}{q^e},\qquad
 r=\gamma^h\,\frac{g_m}{g_n},\qquad S=\frac{a^h}{r^e}.
$$
Here $A,B$ are positive integers for large $n$, while $r,S$ are positive rationals of logarithmic height $O(h)+o(W_n)$. This follows from the choice of residue class and $W_m\le2W_n$. In particular $D(B-SA)$ is integral for a denominator $D\le a^{O(h)+o(W_n)}$.

Set $\chi=1-e\eta\ge0$. The relative errors at rows $n,m$ are at most $a^{-\chi n-w(n)+o(W_n)}$ and $a^{-\chi m-w(m)+o(W_n)}$, respectively. Also $SA=a^{\chi m+o(W_n)}$ up to fixed factors. The exact relation between the two shifted powers is
$$
 B-SA=SA\big((rp/q)^e-1\big)-\frac{c(a^h-1)}{q^e}.
$$
The right-hand side, after multiplying by $D$, is bounded by constant multiples of
$$
 a^{\chi h-w(n)+O(h)+o(W_n)}
 +a^{h-e\eta m+O(h)+o(W_n)}.
$$
Because $w(n)\ge W_n$ and $W_n\le n$, both terms tend to zero if $c_0$ is small enough. Hence $B-SA=0$.

It follows that
$$
 SA\big((rp)^e-q^e\big)=c(a^h-1)\ne0.
$$
Writing $r=u/v$ in lowest terms, $up$ and $vq$ are comparable positive integers and distinct. The absolute difference of their $e$-th powers is at least a constant times $(vq)^{e-1}$, so $|(rp)^e-q^e|\gg q^{e-1}/v$. Using the height bound for $v$, the left side has size at least $a^{(1-\eta)m-O(h)-o(W_n)}$ up to constants. This exceeds $|c|a^h$ for our small $c_0$, a contradiction.

In each residue class, the remaining consecutive pairs for which $W_m>2W_n$ can occur at most $O(\log X)$ times, since $W$ is nondecreasing and bounded by $X$ up to $X$. All other consecutive qualifying rows in $(Y,2Y]$ have gap at least $c_0 W_Y$. Summing the counts over dyadic intervals and the fixed number of residue classes gives the stated bound.


## Algebraic centers without a rational power

Suppose instead \(1<\gamma\le a^{1/e}\) is positive algebraic, with \(D=[\mathbb Q(\gamma^e):\mathbb Q]\), and assume \(\eta>(D-1)/(eD)\). There is no rational-power assumption if the band is narrowed to
\[
 \left|p-\lambda g\gamma^n\right|\le a^{((eD+1)\eta-D)n-w(n)}.
\]
The same exceptional-row count holds. In the range \(\eta>D/(eD+1)\) this permits bands of exponentially increasing width until the chosen \(w\) eats up the increase. For \(e=2\) and \(a=2\), one example is \(\gamma=(1+\sqrt3)/2\), for which \(D=2\) and \(\eta>2/5\).

If \(\gamma\) has a rational power, the first theorem already applies, since the new bands are no wider. Otherwise consider the same nearby pair, now without splitting into congruence classes, and the same \(A,B,r,S\). The relative errors in row \(n\) are at most \(a^{-D\chi n-w(n)+o(W_n)}\). Choose a fixed positive integer \(M\) such that \(M(\gamma^e)^{-1}\) is an algebraic integer, and clear the denominator of \((g_n/g_m)^e\). Multiplying \(B-SA\) by that denominator and \(M^h\) gives an algebraic integer \(Z\), with total multiplier at most \(a^{O(h)+o(W_n)}\). At each other embedding of \(\mathbb Q(\gamma^e)\), \(Z\) is bounded by \(a^{\chi m+O(h)+o(W_n)}\): \(A\) and \(B\) are of order \(a^{\chi n+o(W_n)}\) and \(a^{\chi m+o(W_n)}\), and each conjugate of \(S\) is bounded by \(a^{O(h)+o(W_n)}\).

At the chosen real embedding the identity in the proof bounds \(Z\) by a constant times
\[
 a^{\chi h-(D-1)\chi n-w(n)+O(h)+o(W_n)}
 + a^{h-e\eta m+O(h)+o(W_n)} .
\]
Multiplying by the bounds at the other embeddings, the first exponent becomes \(D\chi h-w(n)+O(h)+o(W_n)\). The second becomes \(((D-1)-De\eta)m+O(h)+o(W_n)\). Both tend to minus infinity for sufficiently small \(c_0\), by the strict lower bound on \(\eta\). Thus the integer norm has absolute value less than one, forcing \(B-SA=0\). But \(A,B>0\), so \(S=B/A\) is rational and the definition of \(S\) then gives \(\gamma^{eh}\in\mathbb Q\). This contradicts the remaining case and gives the same spacing bound.
