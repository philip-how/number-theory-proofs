# Recurring prime powers for sparse binary translates

*AI-assisted proof note. These fixed-shift statements are about infinitely recurring prime-power divisors, the reverse direction from finding infinitely many squarefree terms. They concern only the specified sparse binary shapes.*

The shifts \(c>0\) with at most three nonzero binary digits, and the shifts of the shape
\[
          c=2^u(1+2^A)(1+2^B),\qquad u\ge0,\ A,B\ge1,
\]
have an ordinary prime \(p\) for which every positive valuation \(v_p(2^n+c)=e\) recurs for infinitely many exponents \(n\). The second family includes four-digit shifts with rectangular exponent support, not every four-digit shift. For these claims the primes \(3,5,17,101,401,1451\) suffice.

For context, an odd prime is ordinary if \(2^{p-1}\not\equiv1\bmod p^2\). If \(-c\in\langle2\bmod p\rangle\) at such a prime, the order modulo \(p^e\) is \(\operatorname{ord}_p(2)p^{e-1}\), and the subgroup modulo \(p^e\) is the full preimage of its subgroup mod \(p\). Thus one exponent class satisfies \(p^e\mid2^n+c\), and exactly one of its \(p\) lifts satisfies the next power. The other lifts have the required exact valuation. Below, “passes at \(p\)” means this subgroup test. Multiplying \(c\) by \(2^u\) does not change it.

## At most three digits

Both 3 and 5 are ordinary and 2 is primitive at each, so failure at either means divisibility of \(c\) by that prime. A one-digit \(c\) is a power of 2. For two digits write the odd part \(1+2^g\). If 3 divides it then \(g\) is odd, whereas divisibility by 5 requires \(g=2\bmod4\). For three digits, divisibility by 3 forces all three exponent positions to have the same parity, as each power of 2 is \(1\) or \(-1\bmod3\). Modulo 5 the three terms are then signed copies of one common unit, and an odd sum of three signs is nonzero mod 5.

## Two binomial factors

Normalize \(u=0\). If 3 and 5 both fail then, on swapping \(A,B\), \(A\) is odd and \(B\equiv2\bmod4\). This is because divisibility by either prime is through one binomial, with respective exponent classes \(1\bmod2\) or \(2\bmod4\).

At 1451, 2 is primitive with order 1450. If this prime fails, exactly the odd exponent can have its binomial zero, and \(A\equiv725\bmod1450\). At 101, of primitive order 100, failure requires \(B\equiv50\bmod100\). In particular \(25\mid A,B\). At 17 the order is 8; with \(A\) odd and \(B\equiv2\bmod4\), failure occurs only for \(A\equiv3,5\bmod8\) (the two choices of \(B\bmod8\) are 2 and 6). The eight products, in rows indexed by \(A\bmod8=1,3,5,7\) and columns \(B\bmod8=2,6\), are
\[
  \begin{pmatrix}15&8\\11&7\\12&3\\16&4\end{pmatrix}\pmod {17}.
\]
The subgroup contains \(-1\), so the outside rows are precisely the middle two.

Now 401 is ordinary of order 200. Put \(w=2^{25}\equiv356\bmod401\), of order 8. Since \(25\mid A,B\) and \(25\equiv1\bmod8\), the product is \((1+w^{A/25})(1+w^{B/25})\) with the exponent residues just found. Its four possible values are
\[
 \begin{pmatrix}369&239\\164&329\end{pmatrix}
   =\begin{pmatrix}2^{105}&2^{55}\\2^{30}&2^{180}\end{pmatrix}\pmod {401}.
\]
Since \(-1\) belongs to this subgroup as well, 401 passes whenever the earlier primes all fail.

Here are finite modular certificates. In each row \(2^d\equiv1\bmod p\); the middle column lists \(2^{d/q}\bmod p\) for the prime divisors \(q\) of \(d\) in increasing order. Each \(p\) is prime by trial division up to \(\sqrt p\). The last column, never one, verifies ordinariness. All entries can be reproduced by square-and-multiply modular exponentiation.

| \(p\) | \(d\) | \(2^{d/q}\bmod p\) | \(2^{p-1}\bmod p^2\) |
|---:|---:|:---|---:|
| 3 | 2 | 2 | 4 |
| 5 | 4 | 4 | 16 |
| 17 | 8 | 16 | 222 |
| 101 | 100 | 100, 95 | 9293 |
| 401 | 200 | 400, 318 | 135940 |
| 1451 | 1450 | 1450, 712, 347 | 2085088 |

## Limits of two simple finite screens

Any prescribed finite set of odd primes with \(v_2(\operatorname{ord}_p(2))\le2\) is avoided by infinitely many of the same two-binomial shifts. Let \(O\) be the least common multiple of the odd parts of their orders; take \(A\) an odd multiple of \(O\) and \(B\equiv2\bmod4\) a multiple of \(O\). At orders of 2-depth 1 or 2 the corresponding binomial vanishes. At odd order the product is \(4\), belonging to the subgroup while its negative does not. Thus all tested primes fail even first-power incidence. The successful six-prime screen above necessarily uses higher 2-depth.

There is a separate obstruction to using only full Fermat moduli. Suppose \(c\) has four nonzero digits and 3 and 5 both divide it. Their exponent positions are then all distinct modulo 4: divisibility by 3 forces two odd and two even positions, and the signed sum of the two \(\pm1\) and the two \(\pm2\) modulo 5 is zero only with both signs present in each pair. If
\[
          c\equiv-2^j\bmod (2^{m}+1),\qquad m=2^s,\ s\ge3,
\]
then 17 already passes. To see this, reduce the four positions modulo \(m\), keeping the corresponding signs, and add the signed target. The original four positions are distinct. A target in a new position gives a nonzero signed sum of distinct powers with magnitude below \(2^m\); a duplicate with opposite sign cancels with the same outcome. A duplicate with equal sign creates a single carry, propagating through successive occupied positions until stopping, cancelling, or reaching position \(m\).

If the carry cancels and gives total zero, it must have consumed all four original positions, which are then consecutive. If it stops below position \(m\), the signed distinct-power sum is nonzero and too small. If it reaches \(m\), the only possible nonzero multiple of \(2^m+1\) has magnitude \(2^m+1\) (the original five-term sum bounds its magnitude below \(2(2^m+1)\)). The remaining signed powers must then sum to \(\pm1\); their positions must be \(0,1,\ldots,k-1\) for their count \(k\). This last fact follows inductively by removing the signed unit and dividing by 2, since a nonempty signed sum of distinct powers cannot vanish. Thus the original positions are cyclically consecutive modulo \(m\) also in this case. Since \(8\mid m\) and 2 has order 8 modulo 17, the actual four positions are cyclically consecutive mod 8 and sum to \(2^h(1+2+4+8)\equiv-2^{h+1}\bmod17\). This proves the obstruction. It applies to the full Fermat modulus, not necessarily to a proper prime factor of it.
