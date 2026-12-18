# Every exponent progression has recurring ordinary squares for signed pure-power shifts

*AI-assisted proof note using the independent kernel-checked \(abc\) theorem. The deduction below has not itself been formalized. This excludes eventual all-squarefreeness on every progression for these shifts; it does not exclude infinitely many squarefree values.*

Fix \(A\ge2\), \(u\ge0\), a sign, and an exponent progression \(n\equiv a\bmod R\), \(R\ge1\). For every \(k\ge1\) there are infinitely many distinct odd primes \(p\), non-Wieferich to base \(A\), for which a subprogression satisfies
\[
                         v_p(A^n\pm A^u)=k.
\]
These primes may be chosen above any finite bound. The assertion includes **both \(2^n+1\) and \(2^n-1\) on every exponent progression**, with no restriction on its small prime factors or on the residue class. Moreover any finite list of signed pure-power tests, possibly in different bases and with fixed exponent offsets, can be satisfied simultaneously on one subprogression using distinct fresh primes. Taking a list of consecutive offsets forces arbitrarily long runs in which every term has a square divisor.

The input is the ordinary statement \(z\ll_\epsilon\operatorname{rad}(xyz)^{1+\epsilon}\) for coprime positive integers \(x+y=z\), specifically \(\texttt{OAI.NumberTheory.ABC.abc.variants.lt_constant_mul}\) in [Sutherland's independent verification report](https://math.mit.edu/~drew/abc/#classicalabc). The use of \(abc\) to find non-Wieferich primes via valuation-one factors of a binomial is classical; see [Silverman, *Wieferich's criterion and the abc-conjecture*](https://doi.org/10.1016/0022-314X(88)90019-4). Here the additional step is exact lifting inside an arbitrary prescribed exponent progression.

## Every sufficiently large row has fresh ordinary factors

For \(m=n-u>0\) let \(N=A^m\pm1>0\) and \(S=\prod_{v_p(N)=1}p\). From \(abc\) applied to the coprime triple \(1,A^m,N\) in the appropriate order,
\[
 N\ll_{\epsilon,A}\operatorname{rad}(N)^{1+\epsilon},\qquad
 \operatorname{rad}(N)\le S\sqrt{N/S}.
\]
Thus for every fixed \(0<\epsilon<1\),
\[
 S\gg_{\epsilon,A}N^{(1-\epsilon)/(1+\epsilon)}.
\]
Consequently for every sufficiently large \(m\), at least one valuation-one prime of \(N\) lies outside any given finite set. Such an odd \(p\) is automatically ordinary for base \(A\). For a minus sign, raise \(A^m\equiv1\bmod p\) to the appropriate index, or use that if \(p\) were Wieferich then the order modulo \(p^2\) would equal the order modulo \(p\), making \(p^2\mid A^m-1\). For the plus sign, the same observation applied to \(2m\), and coprimality of \(A^m-1\) and \(p\), gives \(p^2\mid A^m+1\) in the Wieferich case, again impossible. The fixed factor \(A^u\) never affects these valuations.

Take \(n_0\) sufficiently large inside the starting progression, and choose such a fresh \(p\) including \(p\nmid R\). Write \(d=\operatorname{ord}_p(A)\) and put \(L=\operatorname{lcm}(R,d)\). Then \(A^L\) generates the cyclic principal-unit quotient \((1+p\mathbb Z_p)/(1+p^{k+1}\mathbb Z_p)\): \(d\) is prime to \(p\) and the order rises by a factor \(p\) at every lift for an ordinary prime. On rows \(n=n_0+Lt\) the residue \(A^{n-u}\) stays tame, while its lift runs through every lift of that tame residue modulo \(p^{k+1}\). Exactly \(p-1\) classes of \(t\bmod p^k\) have the desired valuation \(k\) (one class modulo \(p^{k-1}\), with the next vanishing sub-class deleted). Select any one. Its resulting subprogression preserves all constraints already encoded in the starting \(R\). Iterating over a finite menu yields simultaneous exact valuations at distinct primes. Offsets in the exponent merely change the prescribed residue when choosing an initial row.

## Many distinct primes with a bound in terms of the witness prime

For one fixed pure-power test and one starting progression, there are \(\gg_{A,u,R} \log Y/\log\log Y\) such distinct witness primes \(p\le Y\), for all sufficiently large \(Y\). To see this, consider the progression of \(m=n-u\), and set \(g=\gcd(a-u,R)\). Take \(m=gq\) with \(q\) prime in the reduced class \(q\equiv(a-u)/g\bmod R/g\), and take all sufficiently large such \(q\) up to \((\log(Y-1))/(g\log A)\). Each has a valuation-one prime of \(A^{gq}\pm1\) outside the fixed set dividing \(2R A(A^{2g}-1)\) by the simple-part bound. No two distinct \(q,q'\) can use the same prime outside that set: a common prime would make \(\operatorname{ord}_p(A)\) divide \(\gcd(2gq,2gq')=2g\). Their sizes are at most \(Y\). The prime number theorem in the reduced progression gives the count, and the exact lifting argument applies separately to each. This is a lower bound, not a natural density statement about the witness primes.

This argument for arbitrary exponent progressions requires the signed pure-power normalization. For a general shift such as \(+3\), \(abc\) still gives a large valuation-one part, but a valuation-one witness need not be ordinary for base 2; one cannot use the lifting step without new information. The two fixed families in the Erdős problem concern squarefree infinitude as well as recurring squares. Nothing here proves squarefree infinitude for a fixed shift.
