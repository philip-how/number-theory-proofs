# Amplified resultants bound actual common divisors of shifted powers

*AI-assisted research note. The bound is for common divisors with a specified algebraic layer, not an unrestricted bound for the prime-square divisors of a fixed shift.*

Fix an integer \(A\ge2\), nonzero shifts \(c_1,\ldots,c_m\), and a polynomial \(P\in\mathbb Z[X]\) with \(P(0)\ne0\). Assume \(A,|c_1|,\dots,|c_m|\) are multiplicatively independent. Put \(L=\log M(P)\), the logarithm of the Mahler measure, and for \(k\ge1\) and \(n_i\ge0\) put \(S=\sum_i n_i\). For all sufficiently large \(k\), let
\[
 G=\gcd\bigl(P(A^k),A^{n_1}+c_1,\ldots,A^{n_m}+c_m\bigr)>0.
\]
There is a finite explicitly determined set of rational affine exceptional relations among \(k,n_1,\ldots,n_m\), depending only on the fixed data. Outside them one has
\[
 \log G\ll k^{1/(m+1)}(1+S/k)^{m/(m+1)}.
 \tag{1}
\]
If \(M(P)=1\), there are no exceptions, and the right hand side can be replaced by \(k^{1/(m+1)}\) **for all \(n_i\)**. For arbitrary \(P\) and \(m\ge2\) there is also the exception-free bound
\[
 \log G\ll k^{1/m}(1+S/k)^{(m-1)/m}.
 \tag{2}
\]
All implied constants are allowed to depend on the fixed bases, shifts and polynomial. In particular, for fixed \(P\) and a single \(+3\), the genuine common divisor of \(P(2^k)\) and \(2^n+3\) is at most \(\exp(O_P(\sqrt{k+n}))\) outside explicit affine rows. This bounds the **whole** common divisor, not only its largest prime. It therefore bounds every actual \(p^a\) in a specified layer without modeling a square lift.

## Compressing the exponent modulo \(k\)

It suffices to work with the base-coprime part \(G_0\) of \(G\): at any prime dividing \(A\), the valuation of \(P(A^k)\) is eventually the fixed valuation of \(P(0)\). The actual congruences modulo \(G_0\) give \(A^{n_i}\equiv-c_i\); all these residues are units. For an integer \(T\ge1\), compare the \((T+1)^m\) residues of \(\sum_i a_i n_i\bmod k\) with \(0\le a_i\le T\). By the pigeonhole principle the difference of two vectors gives a nonzero vector \(a\) with \(|a_i|\le T\) and
\[
 \sum_i a_i n_i=qk+s,\qquad |s|\ll k/(T+1)^m.
\]
Here \(q\) can have either sign and \(|q|\le TS/k+|s|/k\). Write \(C_+=\prod_{a_i>0}(-c_i)^{a_i}\) and \(C_-=\prod_{a_i<0}(-c_i)^{-a_i}\); use \(u_\pm=\max(\pm u,0)\) for signed integers. The congruences imply
\[
 G_0\mid F(A^k),\qquad
 F(X)=A^{s_+}C_-X^{q_+}-A^{s_-}C_+X^{q_-}.
\]
Together with \(G_0\mid P(A^k)\), integral Bézout for the resultant gives \(G_0\mid\operatorname{Res}(P,F)\). If the resultant is nonzero, its archimedean product over the roots of \(P\), with the leading coefficient included even when \(P\) is nonmonic, gives
\[
 \log|\operatorname{Res}(P,F)|
 \le d\log2+d|s|\log A+dT\sum_i\log|c_i|+|q|L ,
 \qquad d=\deg P.
\]
Indeed each \(|F(\alpha)|\) is at most \(2A^{|s|}\prod_i|c_i|^{|a_i|}\max(1,|\alpha|)^{|q|}\). This height bound is \(O(k/(T+1)^m+T(1+S/k))\). Pick \(T\) comparable to \((k/(1+S/k))^{1/(m+1)}\) when this is at least 1, or use the trivial \(\log G\ll k\) bound otherwise. This proves (1) in the absence of a collision. If \(L=0\), there is no \(q\)-cost: use \(T\asymp k^{1/(m+1)}\), independently of \(S\).

## Where zero resultants can occur

Let \(Q\) be an irreducible factor of \(P\) of degree \(e\), and let \(\alpha\) be a root. Set \(N_\alpha=\operatorname{Norm}_{\mathbb Q(\alpha)/\mathbb Q}(\alpha)\ne0\), the signed rational constant-to-leading coefficient ratio with the usual degree sign. Choose rational linear functionals \(\ell_0,\ldots,\ell_m\) on the rational prime-valuation vectors, dual on the independent vectors belonging to \(A,|c_1|,\ldots,|c_m|\). Only finitely many prime coordinates are needed, and the functionals can be constructed by rational elimination. Let
\[
                     \lambda_i=\ell_i(v(N_\alpha))/e.
\]
If \(F(\alpha)=0\), then \(\alpha^q A^s=\prod_i(-c_i)^{a_i}\). Taking norms and the indicated valuation functionals yields
\[
                  q\lambda_0=-s,\qquad q\lambda_i=a_i\quad(1\le i\le m).
\]
Here \(q\ne0\), since the \(a\)-vector is nonzero. Hence a collision implies the explicit exceptional relation
\[
                 \sum_{i=1}^m\lambda_i n_i=k-\lambda_0.
\]
These relations are necessary, not sufficient; an individual candidate is tested exactly by its root relation or polynomial gcd. If \(M(P)=1\), then \(P\) is, up to sign, a product of cyclotomic polynomials (and \(X\) is excluded). Every norm vector is zero, so there is no collision. For \(A=2,m=1,c_1=3\), the \(\lambda\)'s are just \(v_2(N_\alpha)/e\) and \(v_3(N_\alpha)/e\). Thus there is at most one rational affine exceptional row per factor; it is absent unless \(q\lambda_1=a_1\) is possible. Such exceptions cannot simply be ignored, for instance \(P(X)=X+3,n_1=k\) gives the full value as a common divisor.

When \(m\ge2\), the directions \((a_1,\ldots,a_m)\) of all possible collisions lie in at most \(d\) fixed rational lines. Repeat the first pigeonhole argument with \(O((T+1)^{m-1})\) bins chosen so that the occupied bin contains more than \(1+d(T+1)\) points. A rational line through one point meets the integer box in at most \(T+1\) points by projection to a nonconstant coordinate. Thus one can choose the second point in the bin to avoid every collision direction. This gives \(|s|\ll_P k/(T+1)^{m-1}\) instead; optimizing the same height estimate proves (2). For sufficiently small \(T\) a fixed larger constant box suffices.

## An explicit centered version, and the pure cyclotomic case

For \(m=1\), one can alternatively take \(a_1=1\), \(n=qk+s\) with \(|s|\le k/2\), and, say, \(A=2,c_1=3\). The above norm calculation gives
\[
                 \log_2 G\le dk/2+q\log_2 M(P)+O_P(1)
\]
when there is no collision. In particular large primes \(p\mid P(2^k)\) with \(\log_2p>(d/2+\eta)k\) cannot hit \(2^n+3\) for \(n\) up to a suitable constant times \(k^2\); the amplified bound (1) goes further and can apply even when \(\log p=o(k)\). A higher actual depth \(p^v\) dividing both terms replaces \(\log p\) by \(v\log p\). One may apply these bounds to the individual primitive factors of \(P\); outside the fixed prime divisors of their pairwise resultants, a prime cannot divide two different factors at the same argument.

There is also an entirely elementary group version when \(P\mid X^b-1\) for a fixed \(b\). The order of \(A\) modulo \(G_0\) is at most \(bk\); all \(-c_i\) belong to the same cyclic subgroup at an actual joint hit. Compare the \((U+1)^{m+1}\) products \(A^{u_0}\prod_i(-c_i)^{u_i}\) with \(0\le u_i\le U\); taking \(U=\lfloor(bk)^{1/(m+1)}\rfloor\) guarantees a collision modulo \(G_0\). Multiplicative independence means the resulting two integers are unequal, and their difference has logarithmic size \(O(U)\). Thus one gets \(\log G\ll (bk)^{1/(m+1)}\), or the same with \(bk\) replaced by the actual order modulo \(G_0\). For a power of such a \(P\) use the elementary \(\gcd(x^v,y)\mid\gcd(x,y)^v\).

These estimates constrain a fixed shift only on specified polynomial layers and, in the joint version, selected simultaneous contacts; they do not constrain an arbitrary isolated high prime for fixed \(+3\). The role of multiplicative independence is indispensable for the group argument.
