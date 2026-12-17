# Common divisors of two different shifted factorials

*AI-assisted proof note. Uses Alpöge et al.'s effective Subspace Theorem. This is a common-divisor bound, not a squarefreeness theorem.*

**Theorem.** For any fixed nonzero integers \(s,t\), uniformly for integers \(m>n\ge1\) with \(n!+s\ne0\) and \(m!+t\ne0\),
\[
 \log \gcd(|n!+s|,|m!+t|)=o(\log m!)\qquad(m\to\infty).
\]
The estimate does not prescribe how \(m-n\) grows.

## 1. A curve cannot contain arbitrarily large pairs of factorials

Suppose a fixed nonzero \(F\in\mathbb Q[U,V]\) vanishes at \(U=n!,V=m!\) on a sequence with \(m>n\to\infty\). Among the finitely many terms of \(F(U,V)\), the largest in absolute value must have another within a fixed multiplicative factor. Pass to a subsequence with the same two monomials. Since \(U,V\to\infty\), their exponent differences are nonzero and of opposite signs. Thus for fixed coprime positive integers \(a,b\),
\[
 b\log V-a\log U=O_F(1).
\]
The case \(a<b\) contradicts \(V>U\); \(a=b\) would bound \(V/U\), which is at least \(n+1\). Thus \(a>b\). Stirling first gives \(m/n\to a/b\) and then \(bm-an=O_{a,b,F}(n/\log n)\).

Put \(W=V/U^{a/b}\), bounded above and away from zero. Divide \(F(U,WU^{a/b})\) by the highest power of \(U\) present. Its leading term is a nonzero fixed polynomial \(P(W)\) because different terms of the same \(U\)-weight have distinct powers of \(W\). All lesser \(U\)-weights differ by at least \(1/b\), so \(|P(W)|\ll_F U^{-1/b}\). On a further subsequence there is a fixed positive real root \(\alpha\) of \(P\) with \(|W-\alpha|\ll_F U^{-1/(b\deg P)}\); a nonzero constant \(P\) instead gives an immediate contradiction. Consequently \(Z=W^b=V^b/U^a\) approaches \(\alpha^b\) at the same exponential rate in \(n\log n\).

On the other hand, Legendre's formula gives
\[
 |v_p(Z)|\le \frac{|bm-an|}{p-1}
       + O_{a,b}\left(1+\frac{\log m}{\log p}\right)\quad(p\le m).
\]
Summing these bounds with weight \(\log p\) yields \(\log H(Z)=O_F(n)\): use \(\pi(m)=O(m/\log m)\), \(\sum_{p\le m}\log p/(p-1)=O(\log m)\), and \(m\asymp n\). Here \(H\) is the multiplicative rational height. Liouville's inequality forces \(Z=\alpha^b\) eventually (and immediately contradicts the approximation if \(\alpha^b\) is irrational). A fixed rational \(Z\) is impossible too, since for large \(n\) a prime between \(n\) and \(m\) appears in its numerator. This proves the curve assertion.

## 2. The moving set of places

We use the rational case of the effective Subspace Theorem: with the dimension, list of available rational forms, and approximation exponent \(\delta>0\) fixed, a point satisfying the normalized product bound \(H(\mathbf x)^{-R-\delta}\) and
\[
 \log H(\mathbf x)> C\left(1+\sum_{p\in S}\log p\right)
\]
has a nonzero rational linear relation with bounded coefficient height, independently of the finite set \(S\). At every selected place the \(R\) forms must be linearly independent. The uniformity in the set of places and the independence of the conclusion's height bound from \(S\) are essential. See the [independently kernel-checked EffectiveSubspaceProved solution](https://math.mit.edu/~drew/alpoge-anon-claude/release/project-11/index.html) and the [Lean statement description](https://www.math.uwaterloo.ca/~mrubinst/alpoge_41_statements/). The application below is not itself Lean-formalized.

Write \(U=n!\), \(V=m!\), \(G=\gcd(|U+s|,|V+t|)\). If \(G\ge V^\varepsilon\) along an infinite sequence, then both \(n,m\) grow. Take a fixed integer \(L\ge2\) and make \(R=(L+1)^2-1\) integral coordinates
\[
 X_{ij}=\frac{U^iV^j-c_{ij}}G,\qquad
 c_{ij}=(-s)^i(-t)^j,\quad 0\le i,j\le L,\quad (i,j)\ne(0,0).
\]
Use the coordinate forms at infinity. At every \(p\le m\) use \(X_{LL}\) and the \(R-1\) forms \(X_{ij}-(c_{ij}/c_{LL})X_{LL}\); these are a fixed invertible triangular change of forms. Since \(U,V\) are \(p\)-adically integral, the numerator of each of the latter forms has norm at most \(\max(1,|c_{ij}/c_{LL}|_p)|U^iV^j|_p\), and the anchor numerator has norm at most 1. The product of the rational coefficient factors over all primes is a fixed constant. The part of \(G\) supported on \(p\le m\) divides \(|t|\) for large \(m\): no \(p\nmid t\) in this range divides \(V+t\), and for every \(p\mid t\) eventually \(v_p(V)>v_p(t)\).

Thus finite-place products cancel the archimedean monomial factors other than the anchor. The total unnormalized product over infinity and \(p\le m\) is
\[
 \ll_{s,t,L} \frac{U^L V^L}{G^R}\le C_{s,t,L}V^{2L-\varepsilon R}.
\]
Take \(L\) large enough that \(\varepsilon R>4L\). Since \(H(\mathbf X)\ll_{s,t,L}V^{2L}\), the unnormalized product is eventually at most \(H(\mathbf X)^{-1/2}\). The product of the local max norms at the selected places is at least \(H(\mathbf X)\) because the coordinates are integral elsewhere. Dividing by those norms to the \(R\)th power gives the required normalized inequality with \(\delta=1/2\). If one of the form values is zero, it already gives a fixed relation and the same conclusion below.

The height of the coordinate ratio \(X_{LL}/X_{01}\) shows \(\log H(\mathbf X)\gg_L\log V\): its ordinary absolute value is at least a fixed multiple of \(V^{L-1}\) for large inputs. Meanwhile \(\sum_{p\le m}\log p=O(m)\) and \(\log V\asymp m\log m\). The effective height threshold therefore holds. There are just finitely many rational projective relation vectors of the bounded height. Select one occurring infinitely often and multiply its relation by \(G\); distinct monomials with at least one nonzero coefficient give a **nonzero** fixed polynomial equation \(F(U,V)=0\). This contradicts Section 1.

## Consequence for products

Fix a finite list of permissible nonzero shifts, an integer \(d\ge2\), and a bound on the number of factors. For distinct rows \(n_i\), the \(d\)-free part of \(\prod_i |n_i!+s_i|^{u_i}\), \(1\le u_i<d\), has logarithm comparable from below to \(\log(\max n_i)!\) for large \(\max n_i\). Indeed, [effective Ridout applied to a single shifted factorial](effective-ridout-smooth-backbone-powerfree-kernels.md) supplies logarithmic \(d'\)-free mass \(\gg\log(\max n_i)!\) at the largest row, where \(d'=d/\gcd(d,u_i)\); every prime counted there and not shared by another row retains a nonzero exponent modulo \(d\). Primes shared with other rows remove only \(o(\log(\max n_i)!)\), by the theorem and the bound on the number of rows. This rules out such products being perfect \(d\)th powers once the largest row is sufficiently large. It does not rule out a square divisor of a single shifted factorial, or a succession of different square divisors in different rows.

## Mixed factorial and exponential rows

For any fixed integer \(A\ge2\) and fixed nonzero \(s,t\), with both shifted terms nonzero,
\[
 \log\gcd(|n!+s|,|A^m+t|)=o\bigl(\max(\log(n!),m\log A)\bigr).
\]
If the gcd were at least a fixed power of \(M=\max(n!,A^m)\), both \(n,m\) would grow and \(m\asymp n\log n\), since the gcd is at most either shifted term. In the moving-place argument now take \(U=n!,V=A^m\) and \(S=\{p\le n\}\cup\{p:p\mid A\}\). All prime divisors of \(U,V\) belong to \(S\). For large \(n\), the \(S\)-part of the gcd divides \(|s|\), by applying the valuation argument to \(U+s\). The sum of the log primes in \(S\) is \(O_A(n)\). The identical grid bound is \(O_{A,s,t,L}(M^{2L}/G^R)\); the projective height has logarithm \(\gg_L\log M\) by the same coordinate-ratio argument and comparability of the two logs. We again obtain a fixed nonzero polynomial relation \(F(n!,A^m)=0\) on a subsequence.

Fix one prime \(p\mid A\). Among the nonzero monomials of \(F\), choose one with minimum exponent of \(V\), and within that group minimum exponent of \(U\). Since \(v_p(A^m)\asymp_{p,A}n\log n\) whereas \(v_p(n!)\asymp_p n\), that monomial has strictly smallest \(p\)-adic valuation for large \(n\), including the fixed valuations of the coefficients. Consequently the polynomial cannot vanish. In particular the shared prime mass between the factorial and power-of-two experiments is negligible regardless of the relative growth of their indices.

More generally, the grid step alone gives the following useful principle. On a family of integer pairs \(U,V\to\infty\) with \(\log\operatorname{rad}(UV)=o(\log\max(U,V))\), fix nonzero shifts \(s,t\). Pairs whose shifted common gcd **away from the primes dividing \(st\)** exceeds any fixed power of \(\max(U,V)\) eventually lie on a finite collection of bounded-height polynomial curves. Indeed \(S=\{p:p\mid UV\}\), the part of that gcd supported on \(S\) is trivial, and the same normalized product and moving-place threshold apply. To conclude the common-divisor bound requires an additional exclusion of those curves; that step above uses special properties of factorials and exponentials, respectively.

## An effective decay rate and moving shifts

Let \(\log_j\) denote the \(j\)-fold iterated natural logarithm, evaluated at sufficiently large arguments. For fixed shifts the theorem has the effective bound
\[
 \log G\ll_{s,t} \log(m!)\sqrt{\frac{\log_4 m}{\log_3 m}}.
\]
For any fixed \(0<\eta<1\) the same bound holds uniformly for the **radical** of the common gcd when \(0<|s|,|t|\le\exp(m^{1-\eta})\), except in the exact proportionality case \(t=s(m!/n!)\). Only nonzero shifted terms are considered. An identical valuation argument without the radical is not asserted for moving shifts.

Here are the uniform estimates. Take \(L=\lfloor c\sqrt{\log_3 m/\log_4 m}\rfloor\) with a sufficiently small absolute \(c>0\). In the moving case use \(G=\operatorname{rad}\gcd(|U+s|,|V+t|)\), so its part on \(p\le m\) divides \(|t|\); the fixed case uses the full gcd as before. Assume \(\log G\ge 6\log V/L\). Thus \(n\gg m/L\) and \(\log n\asymp\log m\), since \(G\le U+|s|\). Put \(J=1+\log(2|s|)+\log(2|t|)\). In the grid estimate the log of the multiplicative constant is \(O(RLJ)\): archimedean coefficients and finite-place rational coefficient factors each cost \(O(LJ)\) per form, as does the bounded contribution of \(G\) on \(S\) (in fact \(O(J)\) per form). This is \(o(L\log V)\). It follows that the normalized inequality still holds with \(\delta=1/2\).

The theorem's threshold multiplier in dimension \(R\) with at most \(2R\) available forms and fixed \(\delta=1/2\) is \(\exp(\exp(O(R\log R)))\). For the stated small \(c\) it is \(o(\log m)\), while \(1+O(LJ)+\sum_{p\le m}\log p=O(m)\). The coordinate ratio as above gives \(\log H(\mathbf X)\gg L\log V\), since \(U,V\) dwarf the shifts. The bounded-height relation then produces a nonzero polynomial \(F\) of bidegree at most \(L\) with all coefficient logarithmic heights at most \(B=\exp(O(L^2))J\). For every fixed \(K\) we have \(B=o(n/L^K)\).

Two largest monomials give coprime integers \(1\le b\le a\le L\) with \(|b\log V-a\log U|=O(B+\log L)\). In particular \(m=O(Ln)\); Stirling yields
\[
 |bm-an|\ll \frac{L^2n\log(2L)+B}{\log n}.
\]
As in Section 1, \(Z=V^b/U^a\) consequently satisfies \(\log H(Z)\ll L^3 n+B\). The leading-face polynomial \(P\) evaluated at \(W=Z^{1/b}\) has \(|P(W)|\le \exp(O(LB))U^{-1/b}\). If \(P(W)\ne0\), its degree over \(\mathbb Q\) is at most \(b\), its height is bounded using \(h(W)=\log H(Z)/b\), and Liouville gives
\[
 -\log|P(W)|\ll L^4 n+L^3B.
\]
This contradicts the upper bound because \(\log n/L^5\to\infty\). Thus \(P(W)=0\), so the elementary root-height bound after clearing denominators gives \(\log H(Z)=O(L^2 B)\). If \(a>b\), the Stirling estimate implies \(m/n\ge1+1/(2L)\), and the classical prime number theorem with its effective error term gives \(\sum_{n<p\le m}\log p\gg n/L\). Each such prime divides the reduced numerator of \(Z\), contradicting \(L^2B=o(n/L)\). If \(a=b=1\), the same two-term estimate gives \(\log(V/U)=O(B+\log L)\). For fixed shifts this contradicts \(V/U\ge n+1\) since \(B+\log L=o(\log n)\). For moving shifts \(G\mid t-s(V/U)\); unless this is zero its log absolute value is \(O(B+J+\log L)=o(\log V/L)\). This contradicts the assumed lower bound on \(\log G\). The exact zero is the stated proportionality exception.

**Growing collections of rows.** Fix \(d\ge2\) and a finite list of nonzero shifts. For sufficiently small fixed \(c>0\), take any at most \(c\sqrt{\log_3 M/\log_4 M}\) distinct indices in \([M,2M]\), with one shift from the list assigned to each index. Every term then has at least a constant times \(\log(M!)\) in logarithmic prime mass from primes whose exponent is nonzero modulo \(d\) and which divide **none** of the other selected terms. Indeed, the effective Ridout bound supplies this much \(d\)-free mass at each single row; since each prime enters that kernel to exponent at most \(d-1\), it also supplies proportional unweighted log prime mass. Each other row costs at most the logarithmic gcd bound just proved. Choosing \(c\) small makes the total deletion at most half the available mass. The argument is deterministic and imposes no distribution, parity, or spacing condition on the selected indices. As before, it does not require all primes in any row to occur to exponent one.
