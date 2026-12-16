# Exact cross-layer multiplicity detector for dyadic cyclotomic factors

*AI-assisted proof note, December 2026. This is a valuation identity and converse, not a bound on the availability of Wieferich squares.*

Take an integer \(B\ge2\) and odd \(r\ge3\), put \(C=B^r\), and set
\[
 N_j=\frac{C^{2^j}+1}{B^{2^j}+1},\qquad
 D_j=(N_j^2-2N_j+2)N_{j+1}-N_j^2 .
\]
These are integers. Write \(Q(x,y)=y^2+(1-x)y+x+2\). Then for \(j=0\)
\[
 D_0=\frac{(C-1)(C-B)Q(B,C)}
                {(B+1)^2(B^2+1)},
\tag{1}
\]
and the subsequent formulas are obtained by simultaneous squaring. In particular, for \(B=2^{2^t}\), \(r\) an odd prime, and \(p\) with exact order \(2^{s+1}r\) for base \(2\bmod p\), where \(s<t\),
\[
 v_p(D_0)=v_p(2^{p-1}-1).
\]
Indeed \(C\equiv1\), \(B\) has order \(r\), and the other factors in (1), including \(Q(B,C)\equiv4\), are \(p\)-units. Thus two later adjacent cyclotomic layers record the exact multiplicity of the earlier primitive factor. This holds simultaneously for all earlier dyadic levels at the fixed odd rank.

## Converse from three adjacent detectors

For any odd prime \(p\) not dividing \(\prod_{j=0}^3(B^{2^j}+1)\),
\[
 v_p(\gcd(D_0,D_1,D_2))
   =v_p((C-1)(C-B)).
\tag{2}
\]
In particular, for prime \(r\), if the primes dividing \(N_0-1\) are discarded as well, the surviving primes in the gcd have precisely \(\operatorname{ord}_p(B)=r\), with the exact valuations of \(B^r-1\). Thus (2) has no unknown exceptional prime family. It is a different expression for the earlier primitive factor, not a faster factoring method.

To prove (1), expand its numerator, substituting \(N_0=(C+1)/(B+1)\) and \(N_1=(C^2+1)/(B^2+1)\), or use
\[
 (2/N_0-1)^2-(2/N_1-1)=\frac{2D_0}{N_0^2N_1}.
\]
For (2), first suppose \(p\mid B\). Then \(Q\) and \(C-1\) are units, and the valuations of \(C-B=B(B^{r-1}-1)\) double on each squaring; their minimum is the initial value. For \(p\nmid B\), if \(C\equiv1\) or \(C\equiv B\), \(Q\) reduces to \(4\) or \(2(B+1)\), respectively. Either is a unit, including when both congruences hold. These valuations are preserved on simultaneous squaring by the unit factors \(C+1\) and \(C+B\) for each branch that vanishes; a branch that was a unit stays a unit in this case since \(B^{2^j}+1\not\equiv0\).

Otherwise a common prime of the three \(D_j\) must give \(Q(B,C)=Q(B^2,C^2)=Q(B^4,C^4)=0\bmod p\). Indeed the only way to enter one of the branches after a squaring is \(C=-1\) or \(C=-B\) at the preceding step. The first makes the preceding \(Q\) equal \(2(B+1)\), the second \(2(B^2+1)\), both excluded. Apply this twice. Eliminating \(B\) via \(B=(C^2+C+2)/(C-1)\) makes \(C\) a common root of the two polynomials
\[
\begin{aligned}
 A(X)&=2X^4+3X^3+5X^2+3X+3,\\
 E(X)&=(X^2+X+2)^4(X+1)(X^2+1)
                   -(X^8+X^4+2)(X-1)^3.
\end{aligned}
\]
For transparency, \(E\) has coefficients \(8,16,48,94,150,186,194,158,110,42,18\) in descending order. The \(14\times14\) Sylvester determinant has absolute value \(160432128=2^{20}\cdot3^2\cdot17\). This can be computed by fraction-free elimination on the matrix with the ten shifted rows of \(A\) and the four shifted rows of \(E\). For \(p=3\) or \(17\), \(B\bmod p\) is either \(1\) (so \(C=B\)), \(0\) (already handled), or a nonidentity element of order \(2,4,8\), or \(16\); the latter possibilities violate the denominator exclusion. This proves (2). Finally \(N_0-1=(C-B)/(B+1)\) removes exactly the alias branch \(C=B\), so the remaining nontrivial orders divide \(r\) and for prime \(r\) equal it.

No cancellation or size information for the number of such primes is provided by (1) or (2). In particular an isolated squared primitive prime can satisfy the identities with no contradiction.
