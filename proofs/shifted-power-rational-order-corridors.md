# Rational corridors for orders and prime divisors of shifted powers

*December 2026. AI-assisted proof note; no priority claim.*

Fix integers \(a\ge2\), \(|c|\ge2\) with \(a,|c|\) multiplicatively independent, and fixed \(0<A<B\). Write \(X<n\le2X\). We consider either of two kinds of hits, with \(AX\le T\le BX\):

- \(p\mid a^n+c\) and \(T=p-1\);
- \(p^e\mid a^n+c\) for some \(e\ge1\), and \(T=\operatorname{ord}_{p^e}(a)\).

We omit primes dividing \(ac\). In the second case the prime can be arbitrarily large; only its order is restricted. Count pairs \((n,p)\) among these hits for which there are positive integers \(j,k\) and an integer \(h\) with
\[
 j\le J,\qquad |h|\le H,\qquad jT=kn+h.
\]
For \(1\le J\le X\), \(1\le H\le AX/2\), the count in either case is
\[
 \ll_{a,c,A,B}
 \frac{J^3+JH(J+H)\log(2\min(J,H))}{\log X}. \tag{1}
\]
In particular, taking \(J,H=o(X^{1/3})\) excludes *all* these corridors for a density-one set of integer rows. Taking \(J,H=o((X/\log X)^{1/3})\) does the same relative to the prime rows. For primes \(n\), once the fraction \(k/j\) is in lowest terms, the \(h=0\) term \(J^3\) can additionally be replaced by \(J^2\). Thus for bounded \(H\) the prime-row result allows \(J=o(\sqrt X)\). This is a count on the union of the corridors, not a separate estimate that must be multiplied by the number of rational slopes.

## Proof

The allowed slopes are in a fixed compact subinterval of \((0,\infty)\), since \(jT=kn+h\), \(n\asymp X\) and \(|h|\le AX/2\). In particular \(k\ll J\) and \(j\ll k\). For fixed \(k,h\), an actual hit gives
\[
 M_{k,h}=
 \begin{cases}
 a^h(-c)^k-1,&h\ge0,\\
 (-c)^k-a^{-h},&h<0
 \end{cases}
\]
divisible by \(p\) in the first case, and by \(p^e\) in the second case, since \(a^{jT}=1\) in the appropriate unit group. This is the usual [integer-slope marker](factorial-exponent-prime-support.md), now used for the actual order or for a growing family of rational slopes. Multiplicative independence makes \(M_{k,h}\ne0\), and \(\log|M_{k,h}|\ll_{a,c} k+|h|\).

In the prime-size case \(p\asymp X\), so there are \(O((k+|h|)/\log X)\) possible primes for \(k,h\). In the order case \(p^e\ge T\ge AX\), and hence each underlying prime that can occur contributes at least \(\log(AX)\) to \(\log|M_{k,h}|\). There are again only \(O((k+|h|)/\log X)\) underlying primes. For each such prime there are only \(O_{A,B}(1)\) distinct orders in the specified window: for odd \(p\) the orders as \(e\) grows are constant up to a threshold and then grow by successive factors \(p\), by lifting the order. The same conclusion holds at 2 by starting the lifting sequence at modulus 4. Counting each distinct order rather than every lift suffices, since (1) counts \((n,p)\).

For fixed \(p,T,k,h\), we now use the congruence \(jT\equiv h\bmod k\). There are at most \(O(\gcd(k,T))\) solutions in \(1\le j\ll k\), or none if that gcd does not divide \(h\). Thus there are \(O(\gcd(k,h))\) choices when \(h\ne0\) and each fixes \(n\). If \(h=0\) we may take the bound \(O(k)\), which summed against the marker's cost \(O(k/\log X)\) gives \(O(J^3/\log X)\). For prime \(n\) and reduced \(k/j\), \(h=0\) forces \(j\mid n\), hence \(j=1\) when \(j\le J\le X<n\); this yields the \(J^2\) improvement.

Finally, for nonzero \(h\) use \(\gcd(k,h)=\sum_{d\mid k,\,d\mid h}\varphi(d)\) and
\(\sum_{d\le W}\varphi(d)/d^2\ll\log(2W)\). With \(K\ll J\),
\[
 \sum_{k\le K}\sum_{1\le |h|\le H}
 (k+|h|)\gcd(k,h)
 \ll K H(K+H)\log(2\min(K,H)).
\]
This gives (1). A corridor with \(h=0\) can always be reduced by dividing \(j,k\) by their gcd, without changing its applicability. The estimates do not control primes or orders outside these corridors, and they do not supply whole-squarefree values.

## Appendix: short rational residues at every lifted order

Allow any order $T=\operatorname{ord}_{p^e}(a)\ge D\ge 2$, without putting $T$ in a fixed multiple of the row length. Count distinct incidences $(n,p)$ with $X<n\le 2X$ and some $e\ge1$ for which $p^e\mid a^n+c$ and
$$
 tn\equiv h\pmod T,\qquad 1\le t\le S,\quad 1\le |h|\le H.
$$
There are at most
$$
 \ll_{a,c}
 \frac{SH(S+H)}{\log D}
 \left(1+\frac XD\log(2\min(S,H))\right)
$$
such incidences. The logarithm inside the parentheses can be replaced by $1$ if the pairs $(t,h)$ are coprime, if $H=1$, or if $\gcd(t,T)$ at the witnessing depth has all its prime factors in a fixed finite set. In the last case the implied constant may depend on that set.

If $n$ is restricted to primes and $D\le T\le X^{1-\epsilon}$, the proportion of prime rows in $(X,2X]$ meeting any such incidence is at most
$$
 \ll_{a,c,\epsilon}
 \frac{SH(S+H)\log(2\min(S,H))\log\log(3X)}{D\log D}.
$$
The same logarithm omission applies. For example, with $H=1$ and $D=X^\alpha$ for $0<\alpha<1-\epsilon$, short signed inverses up to $S=o\big(\sqrt{D\log X/\log\log X}\big)$ are simultaneously excluded at every depth on almost all prime rows in this order window. This excludes actual singleton witnesses in that range, including prime squares; it does not control long inverses.

**Proof.** The integer marker is $(-c)^t-a^h$ if $h>0$, and $a^{|h|}(-c)^t-1$ if $h<0$. It is nonzero by multiplicative independence, and its absolute logarithmic height is $O_{a,c}(t+|h|)$. The same prime power $p^e$ divides the marker. For each fixed $(p,t,h)$ retain the least depth satisfying marker divisibility, the order restrictions, and solvability of the congruence (and the fixed-prime-alphabet restriction, if used). Any qualifying witness at a larger depth reduces to this one because the orders form a divisibility chain. The retained power $p^e\ge T\ge D$ consumes at least $\log D$ of the marker's logarithmic height, giving $O((t+|h|)/\log D)$ choices of $p$.

Put $g=\gcd(t,T)$. The row congruence imposes a single class modulo $T/g$, so the number of integer rows is at most $1+Xg/T$ and $g\mid\gcd(t,h)$. Sum over the pairs using the gcd identity in the main proof. If $g$ is supported on a fixed prime set, expand only over divisors with primes in that set; the sum of $\varphi(d)/d^2$ over those divisors is the product of the corresponding factors $1+1/p$, so no growing logarithm is needed. For prime rows in the stated window the class modulo $T/g$ must be reduced, since a prime $n>X$ cannot divide that smaller modulus. Brun–Titchmarsh gives at most $O_\epsilon(X/(\varphi(T/g)\log X))$ primes in the class. Use $\varphi(m)\gg m/\log\log(3X)$ for $1\le m\le X$ and divide by the number of prime rows.

The zero offset $h=0$ also has a separate prime-row bound for $S<D$: at most $O_{a,c}(S^2/\log D)$ incidences, without an upper order cutoff. Indeed the nonzero marker is then $(-c)^t-1$, and the selected least order has $T/g>1$, so a prime row in the class $0\bmod T/g$ must equal $T/g$. With $T\le X^{1-\epsilon}$ this zero-offset case is empty. Finally, when $T>2SH$, two admissible short pairs at the same order must be rationally proportional: $T$ divides their cross determinant, whose absolute value is at most $2SH$.
