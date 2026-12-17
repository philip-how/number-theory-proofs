# Coprime shifted powers in short additive intervals

*AI-assisted. This is an unconditional construction of pairwise coprime rows, not of squarefree rows.*

For every sufficiently large \(X\), some interval contained in \([X,2X]\) of length
\[
 \exp\!\left(O\!\left(\frac{(\log X)^{3/5}}{(\log\log X)^{2/5}}\right)\right)
\]
contains \(\gg(\log X\log\log X)^{1/5}\) positive integers \(n_i\) for which the actual values \(2^{n_i}+3\) are pairwise coprime. The construction yields a base-independent exact identity for the exponent gcds. The [consecutive-multiple construction](plus-three-growing-coprime-packets.md) gives larger short packets when only the coprimality of the values for one fixed base and shift is required.

## 1. A translated set of exponents

It suffices to construct \(k\) small distinct offsets \(a_i\) and a threshold \(k_0\) such that every prime dividing two different pair differences is at most \(k_0\), and the \(v_p(a_i)\) are pairwise distinct for every \(p\le k_0\). Impose for each pair
\[
 N\equiv -a_i\pmod{|a_i-a_j|}.
\]
For a prime at most \(k_0\), all such prime-power congruences are zero, because \(v_p(a_i-a_j)=\min(v_p(a_i),v_p(a_j))\). Above \(k_0\), each prime occurs in at most one difference. So the congruences are consistent. Then
\[
 \gcd(N+a_i,N+a_j)=|a_i-a_j|,
\]
since the difference divides both arguments. A common divisor \(p\) of the corresponding two shifted powers would give \(2^{a_i-a_j}=1\bmod p\), and hence \(2^{N+a_i}=1\bmod p\). It would divide 4. But the rows are odd, proving coprimality. More generally, with a fixed base \(A\) and shift \(c\), pairwise common primes can only divide \(A\) or \(c+1\).

## 2. Offsets by deletion

Start with \(k_0=2k\) vertices and let \(B=Ck_0^3/\log k_0\) for a sufficiently large absolute \(C\). Set
\[
 Q=\prod_{p\le k_0}p^{k_0+1}\prod_{k_0<p\le B}p.
\]
Prescribe \(a_i\equiv p^i\bmod p^{k_0+1}\) for \(p\le k_0\), and \(a_i\equiv i\bmod p\) for \(k_0<p\le B\). Independently choose each \(a_i\) uniformly among the \(Q^2\) integers in its prescribed class in \([1,Q^3]\). These offsets are distinct because of their valuations at 2.

For each unordered pair of distinct edges among the vertex indices \(1,\ldots,k_0\), let the bad event be that some prime \(p>B\) divides both corresponding differences. To estimate it at one prime, condition on one endpoint in each of the two disjoint edges, or on the shared endpoint if the edges meet. The two remaining equalities then concern independent variables, each with a prescribed residue modulo \(p\). Because \(p\nmid Q\), each has probability at most \(1/p+1/Q^2\). The prime cannot exceed \(Q^3\), so summing gives
\[
 \Pr(\text{bad event})\ll \frac1{B\log B}
       +\frac{\log\log(Q^3)}{Q^2}+\frac1Q.
\]
Here the first term is the elementary prime tail \(\sum_{p>B}1/p^2\), and integer bounds would also suffice in the last two terms. There are \(O(k_0^4)\) events. With \(C\) sufficiently large the expected number realized is less than \(k_0/2\), so some choice realizes fewer than \(k_0/2\). Delete one vertex from each realized event. The remaining set has at least \(k\) offsets and no bad pair of edges. The small-prime consistency from §1 still holds after the deletion: the retained valuations are their original, distinct and ordered indices, and primes between \(k\) and \(k_0\) are also treated by this same valuation rule.

By the prime log bound, \(\log Q=O(k^3/\log k)\), so the offset diameter is at most \(\exp(O(k^3/\log k))\). The CRT modulus for translating them, the least common multiple of their pair differences, is at most the product of those differences, hence at most \(\exp(O(k^5/\log k))\). For a small enough constant multiple \(k\) of \((\log X\log\log X)^{1/5}\), this modulus is at most \(X^{1/2}\). Choose a translate \(N\) in its class at or immediately above \(X\). The whole packet lies in \([X,2X]\), with the required diameter. These disjoint prime supports allow each row to have a separate square divisor, so the statement does not settle fixed-shift squarefreeness.
