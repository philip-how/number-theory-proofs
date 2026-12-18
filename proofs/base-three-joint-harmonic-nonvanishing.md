# A base-3 joint harmonic nonvanishing bound

Unconditional. For a prime \(p>3\) let
\[
q_p(3)=(3^{p-1}-1)/p\bmod p,\qquad
D_p=\sum_{\substack{0<j<p/2\\ j\equiv1\ (3)}}j^{-2}
 -\sum_{\substack{0<j<p/2\\ j\equiv2\ (3)}}j^{-2}\pmod p .
\]
The primes where **at least one** of \(q_p(3),D_p\) is nonzero have lower relative natural density at least \(\frac56(1-\sqrt{5/6})>0.0726\). This does not separate the two coordinates and in particular does not prove a positive density of base-3 non-Wieferich primes.

## Harmonic and endpoint identities

Write \(H_{c,k}=\sum_{0<j<p/2,\ j\equiv c\ (3)}j^{-k}\). For \(k=1\), in order of classes \(0,p\bmod3,-p\bmod3\), the three sums are \(-2q_p(2)/3-q_p(3)/2,\ -2q_p(2)/3,\ -2q_p(2)/3+q_p(3)/2\). Indeed the ordinary harmonic sums through \(p/2,p/3\) are \(-2q_p(2),-3q_p(3)/2\): compare the product of the positive remainders of \(aj\) modulo \(p\) with \((p-1)!\) modulo \(p^2\), for \(a=2,3\). The harmonic sum through \(p/6\) is their sum, by splitting the harmonic sum through \(p/3\) into even terms and odd terms and reflecting the latter by \(j\mapsto(p-j)/2\). Thus \(H_{0,1}\) is one third of the sum through \(p/6\). The full class-zero sum through \(p\) is \(-q_p(3)/2\) and equals \(H_{0,1}-H_{p,1}\) by reflection. The total of the three half-classes fixes the last sum.

Fix integers \(T\ge N\) with \(T=N+O(1)\). For \(1\le a\le N\), let
\[
\begin{split}
F_{a,k}&=\sum_{\substack{0<i-1/2<a\\i\equiv a\ (3)}}(i-1/2)^{-k}
       +\sum_{\substack{-a<i-1/2<0\\i\equiv-a\ (3)}}(1/2-i)^{-k},\\
J_{a,k}&=F_{a,k}
-\sum_{\substack{0<j\le T+a\\j\equiv a\ (3)}}j^{-k}
+(-1)^k\sum_{\substack{0<j\le T-a\\j\equiv-a\ (3)}}j^{-k}.
\end{split}
\]
For \(O_{a,k}(t)=(t+a)^{-k}-(-1)^k(t-a)^{-k}\), shifting the two sums at endpoints gives
\[
\mathop{\sum}_{t\in3\mathbf Z,\ T<t<p/2}^{\rm oriented} O_{a,k}(t)
=J_{a,k}+H_{a,k}-(-1)^kH_{-a,k}\pmod p .
\]
The reverse direction means the negative sum over \(p/2<t\le T\). For \(p>2T\) the identity holds for all \(a\le N\); for \(N<p\le2T\) it holds whenever \(a<p-T\). These restrictions ensure that every physical denominator is nonzero and smaller than \(p\) in absolute value. At the upper endpoint write \(p=6Q+\epsilon\), \(\epsilon=\pm1\), and \(j=3Q+\epsilon i\). Then \(j-p/2=\epsilon(i-1/2)\), and \(j\equiv\epsilon(i-1/2)\bmod p\). When \(\epsilon=-1\), the two halves of the upper correction exchange places and their residue labels are negated; the signs in \(O_{a,k}\) give exactly the same \(F_{a,k}\). At the integral lower endpoint the two corrections are the displayed finite sums in \(J_{a,k}\).

## Determinant and rank gaps

Let \(E_a(t)=(t+a)^{-1}-(t-a)^{-1}\), and let \(K\) be the rational \(N\times N\) matrix
\[
 K_{ab}=\begin{cases}
 -2a(J_{a,1}-J_{b,1})/(a^2-b^2),&a\ne b,\\
 J_{a,2},&a=b.
 \end{cases}
\]
These are the partial fractions of \(E_a(t)O_{b,1}(t)\) with \(O_{c,k}\) replaced by \(J_{c,k}\). At a prime where both \(q_p(3)=0\) and \(D_p=0\), the endpoint identity therefore gives the oriented Gram representation: all three first sums \(H_{c,1}\) agree so their contribution cancels off-diagonal; the diagonal difference \(H_{a,2}-H_{-a,2}\) is zero by the second assumption. In particular, the assumption on \(D_p\) is essential for this matrix.

Set \(L_a=\operatorname{lcm}(1,\ldots,T+a)\), and scale row and column \(a\) by \(L_a\) to form an integer matrix \(M\). All endpoint denominators divide \(L_a\) for \(k=1\), and divide \(L_a^2\) for \(k=2\); upper half-integer terms have odd doubled denominators at most \(2a\). The off-diagonal coefficient's reduced denominator divides both \(L_a\) and \(L_b\), since its numerator is the sum of \(a-b\) and \(a+b\) up to sign. The prime number theorem and Hadamard's inequality give \(\log|\det M|\le (3+o(1))N^2\) whenever the determinant is nonzero.

For \(p>2T\) with both congruences, the rank is at most \(p/6-T/3+O(1)\), the size of the Gram support. For \(N<p\le2T\), call poles with \(a<p-T\) unscaled. Their principal block has rank at most \((T-p/2)/3+O(1)\). Let a scaled pole be active if a denominator of \(J_{a,1}\) or \(J_{a,2}\) is divisible by \(p\). In the lower endpoint only \(T+a\ge p\), \(a\equiv p\bmod3\) can contribute. In the upper endpoint \(a>p/2\) and \(a\equiv(p-1)/2\) or \((p+1)/2\bmod3\) is necessary. One of these two residue classes is \(p\bmod3\), the other is \(0\). Thus the number of active poles is at most
\[
(T+N-p)/3+(N-p/2)/3+O(1)=(2N-p)/2+O(1)
\]
through the relevant range (where \(p\le2N+O(1)\)). On deleting active rows and columns, the only possibly nonzero block of \(M\bmod p\) is the unscaled principal block. In fact a scaled inactive index and an unscaled index cannot have \(a+b\equiv0\bmod p\), and the scaled index cannot contribute a \(p\) in its endpoint denominator. Two inactive scaled indices have no \(p\) in either endpoint denominator and can lose at most one factor of \(p\) from \(a\pm b\), whereas their scalers supply \(p^2\). Diagonal inactive scaled entries also vanish. Hence the rank deficiency is at least \((7p-8N)/6-O(1)\) in this lower range, wherever positive.


There is also an unconditional contribution. For \(2N/3<p<N\), take the rows \(a\equiv-p\bmod3\) in \(T-p<a<2p-T\). Their own endpoint denominators are units: neither upper phase can give a \(p\), and the lower cutoffs rule out the relevant \(p,2p\) multiples. The only possible denominator collision with another pole is \(a+b=p\), since \(a+p>N\) and \(2p-a>N\). Its partner \(b=p-a\) is in the same strip and residue, also inactive. Both row scalers supply a \(p\), so these rows of \(M\bmod p\) are zero. They number \(p-2N/3+O(1)\). For \(N<p<2N\) the same argument for every scaled \(a\equiv-p\bmod3\) gives \((2N-p)/3+O(1)\) zero rows: the only alias partner \(b=p-a\) is also scaled and inactive. Neither zero-row estimate requires either harmonic congruence.

## Nonzero specialization and the density

If primes satisfying both congruences are finite there is nothing to prove. Otherwise take any large such prime \(p_0\), put \(m=\lfloor(p_0-1)/6\rfloor\), \(N=\lfloor3m/4\rfloor\) and \(T=3(m-N)\). The Gram support for \(p_0\) has exactly \(N\) points. Both square evaluation matrices are invertible: a linear combination of \(E_a\) or of \(O_{a,1}\) vanishing on the support vanishes also at its negatives by parity. After clearing \(\prod_{a=1}^N(t^2-a^2)\) the numerator has degree below \(2N\), so it is zero, and the pole residues show that all coefficients vanish. Thus the integer determinant is nonzero.

Write \(u=p/N\). The unconditional low-prime area on \(2/3<u<1\) is \(1/18\). On \(1<u<2\), take the larger of the unconditional \((2-u)/3\) and, at a prime satisfying both congruences, the conditional \((7u-8)/6\). They cross at \(u=4/3\); the integrated ideal deficiency on this band is \(1/2\). On \(2<u<8\) the ideal deficiency is \(4/3-u/6\), with integral \(3\). The PNT therefore gives ideal valuation area \(3+5/9\), in units of \(N^2\). By the determinant upper bound, removing the conditional improvements at the exceptional primes must lose at least \((5/9-o(1))N^2\).

In the same units each removed prime at \(u\) contributes weight
\[
w(u)=\begin{cases}
(3u-4)/2,&4/3<u<2,\\
(8-u)/6,&2\le u<8,\\
0,&\text{otherwise}.
\end{cases}
\]
In particular \(|\{u:w(u)>1-\lambda\}|=(20/3)\lambda\) for \(0<\lambda<1\). If there are \(xN/\log p_0\) exceptional primes, the normalized loss is at most \(x-3x^2/40+o(1)\) for \(x\le20/3\). To see this without assuming the exceptional primes themselves have a distribution, subtract the threshold \(1-3x/20\) from each weight, bound the sum of its positive parts by the prime number theorem, then add back the threshold times the number of exceptions. If \(x>20/3\) the claimed estimate on their number is automatic. Solving \(x-3x^2/40\ge5/9-o(1)\) and using \(p_0\sim8N\) gives the lower fraction \(\frac56(1-\sqrt{5/6})\). Between successive primes satisfying both congruences the complementary fraction can only increase.

A direct check verified all 178,236 upper- and lower-endpoint congruences for the tested primes below 320 and \(T\le60\) under the denominator restrictions (15,810 in reverse intervals).

The determinant method follows [Bachmann's base-2 argument](https://arxiv.org/abs/2612.09531), based on Matsusaka's method. The inverse-square correction is absent by parity in Bachmann's base-2 setup but survives in modulus three. This note does not discard that correction.
