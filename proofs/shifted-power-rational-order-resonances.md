# Prime-square contacts near rational multiples of the order

*AI-assisted proof note, December 2026. No priority claim.*

Fix integers \(A\ge2\) and \(c\) with \(|c|>1\) and \((A,c)=1\). For \(p\nmid Ac\) write \(t=\operatorname{ord}_p(A)\). We bound prime witnesses for actual terms \(A^n+c\) when
\[
 h=bn-at,\qquad 1\le b\le B,\quad |h|\le H,\quad (a,b)=1 .
\]
The bound is uniform in the index \((p-1)/t\). Compare the [earlier rational corridor estimates](shifted-power-rational-order-corridors.md), which include tests on the full lifted order. Here the strip is imposed on the *tame* order even for an actual square hit; the large-gcd refinement and the exact second digit address the remaining lift. We make no claim about phases outside these strips.

## Actual candidate primes

At any tame hit \(p\mid A^n+c\), the prime divides the nonzero integer
\[
 E_{h,b}=A^{\max(h,0)}-(-c)^b A^{\max(-h,0)}.
\]
The total logarithmic mass of distinct eligible primes \(p\ge P\) is \(O_{A,c}(B(H+1)(H+B))\), because one may take the product of these fixed integers over the candidate pairs \((h,b)\). In particular the number of eligible primes is at most that bound divided by \(\log P\), regardless of any upper bound on \(p\).

There is a refinement when the reduced denominator shares a large factor with the order. Suppose \(0<|h|\le H\) and \(d=(b,t)\ge D\ge1\). Then
\[
 d=(b,h),\qquad
 U=A^{\max(h/d,0)},\quad V=(-c)^{b/d} A^{\max(-h/d,0)}.
\]
At a tame contact \(U/V\equiv A^{-at/d}\bmod p\), which has exact order \(d\), since \((a,d)=1\). In the homogeneous factorization of \(U^d-V^d=E_{h,b}\), only the cyclotomic factor \(\Phi_d(U,V)\) can vanish modulo \(p\), since \(d\mid p-1\) and reduction is separable. Thus \(v_p(E_{h,b})=v_p(\Phi_d(U,V))\). The cyclotomic integer is nonzero and has logarithmic size at most \(\varphi(d)\log(|U|+|V|)=O_{A,c}(H+B)\). For fixed \(d\) there are at most \(2BH/d^2\) signed pairs, since both \(h\) and \(b\) are divisible by \(d\). Summing over \(d\ge D\) therefore gives
\[
 \sum_{\substack{p\ge P:\ \text{eligible}\\ h\ne0,\ (b,t)\ge D}}\log p
 \ll_{A,c} BH(H+B)/D.
\]
Exact resonances \(h=0\) are separate: then \(d=b\) and the possible primes are factors of one of \(\Phi_b(1,-c)\) with \(1\le b\le B\). Their total log mass is at most \(O_c(B^2)\).

## Exact second digit and a consequence on polynomial rows

Write \(K=(A^t-1)/p\) and \(J=A^h-(-c)^b\in\mathbb Z_p\), allowing negative \(h\). Assume the tame square precursor \(A^n\equiv-c\bmod p\) and \(p\nmid b\). Then
\[
 A^{bn}-(-c)^b=A^h(1+pK)^a-(-c)^b
     \equiv J+apK(-c)^b \pmod{p^2}.
\]
This binomial expansion holds for either sign of \(a\). Raising the tame contact to the \(b\)th power preserves the valuation of the difference by lifting, so \(p^2\mid A^n+c\) if and only if \(J/p+aK(-c)^b=0\bmod p\). For an ordinary prime (\(p\nmid K\)) this selects one residue for \(a\bmod p\) when \((h,b)\) is fixed. For a Wieferich prime (\(p\mid K\)) it is exactly the test \(p^2\mid E_{h,b}\) within the tame phase, equivalently \(p^2\mid\Phi_d(U,V)\).

Let \(n=f(j)\) for a fixed nonconstant integer polynomial, on rows \(1\le j\le X\) where \(f(j)>0\). Each ordinary prime \(p>X\) supplies at most \(\deg f\) possible rows, since the unique lifted order phase when nonempty includes a fixed residue for \(f(j)\bmod p\). All sufficiently large \(p\) avoid the leading coefficient, and the rows are distinct modulo \(p\). Thus with \(B=X^\beta,H=X^\eta\), if \(\beta+\eta+\max(\beta,\eta)<1\), all but \(o(X)\) rows avoid all such ordinary resonant square contacts, even when there is no upper cutoff on \(p\). For the nonzero-residual subfamily \((b,t)\ge X^\delta\) the sufficient inequality becomes \(\beta+\eta+\max(\beta,\eta)-\delta<1\). Exact resonances independently have \(o(X)\) exceptional ordinary rows if \(2\beta<1\).

The same candidate sets have a reciprocal-order bound: in \(P\le p<2P\), if \(t\ge P^\tau\) and one chooses \(B=P^\beta,H=P^\eta,D=P^\delta\), their reciprocal-order mass for nonzero residuals and \((b,t)\ge D\) is \(O(P^{\beta+\eta+\max(\beta,\eta)-\delta-\tau}/\log P)\). This is summable over dyadic \(P\) when the power is negative. It does not control isolated first hits of unbounded periods in arbitrary initial segments without an additional counting argument. Generic nonresonant singleton prime squares are not excluded by any of these results.
