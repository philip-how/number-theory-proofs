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


## Several algebraic anchors give another power of compression

There is a parallel extension replacing the single \(P(A^k)\) by \(r\) actual anchors \(P_j(A^{k_j})\). Suppose the fixed polynomials \(P_j\) are monic, separable, nonconstant, with nonzero constant terms. Let \(k_1=\max_j k_j\), assume \(n_i=O(k_1)\), and let \(G\) be the gcd of all these anchors and all \(A^{n_i}+c_i\). Assume for each tuple of complex roots \(\alpha_j\) of \(P_j\) that \((A,-c_1,\ldots,-c_m,\alpha_1,\ldots,\alpha_r)\) is multiplicatively independent modulo roots of unity. Then
\[
                         \log G\ll k_1^{1/(m+r)}.
                         \tag{3}
\]
For example the hypothesis follows by taking independent rational prime supports for \(A,|c_i|\), and a separate designated prime for each \(P_j\) that divides the constant term of every one of its irreducible factors and none of the constants from the other polynomials. This follows by taking norms of any root relation in the common number field containing the tuple.

To prove (3), apply the same pigeonhole construction modulo \(k_1\) to the \(m+r-1\) coefficients in
\[
             \sum_i a_i n_i-\sum_{j=2}^r q_j k_j=q_1k_1+s.
\]
This gives \(|s|\ll k_1/(T+1)^{m+r-1}\), not all of the box coefficients zero, and \(|q_1|=O(T)\). Clear signs to produce the multivariate binomial
\[
 F(\mathbf X)
 =A^{s_+}C_-\prod_j X_j^{q_{j,+}}
       -A^{s_-}C_+\prod_j X_j^{q_{j,-}},
\]
which vanishes at \((A^{k_j})_j\) modulo the base-coprime part \(G_0\) of \(G\). The monic algebra \(\mathcal A=\mathbb Z[\mathbf X]/(P_1(X_1),\ldots,P_r(X_r))\) has an integral monomial basis containing 1. Evaluation modulo \(G_0\) is a row with coordinate 1 on that monomial and annihilates the matrix of multiplication by \(F\); taking the adjugate shows \(G_0\) divides the determinant. Over \(\mathbb C\) this determinant is the product of \(F\) over all the root tuples. It is nonzero by the independence hypothesis, and has logarithmic height \(O(|s|+T)\), using the fixed polynomials. Optimize \(T\asymp k_1^{1/(m+r)}\).

More generally, for each root tuple take the rational span of all toric relations and project their exponent vectors onto the \(m+r-1\) coordinates \((a_i,q_j:j\ge2)\). If every projected subspace has dimension at most \(e<m+r-1\), the same occupancy argument with fewer bins avoids these subspaces and gives \(\log G\ll k_1^{1/(m+r-e)}\) without the full independence assumption. Indeed a translate of an \(e\)-dimensional subspace meets the box in at most \((T+1)^e\) points, by an injective projection to a choice of \(e\) coordinates. If the subspaces have full dimension this argument makes no assertion. Taking powers or repetitions of a single anchor need not provide a new independent anchor.

## Individual cyclotomic residues can be sharper than the height estimate

For \(A=2\), suppose \(p\mid\Phi_b(2^k)\) with \(p\nmid 2b\), and write \(d=\operatorname{ord}_p(2)\), \(g=\gcd(k,d)\), so \(b=d/g\). Choose any \(s\equiv n\bmod g\), and solve \(qk\equiv n-s\bmod d\). If \(p\mid2^n+3\), then \(-3\cdot2^{-s}\bmod p\) is a primitive root of exact order \(b'=b/\gcd(b,q)\). Consequently \(p\) divides the numerator of \(\Phi_{b'}(-3\cdot2^{-s})\), a nonzero rational value of log height \(O(\varphi(b')(|s|+1))\), uniformly in \(b'\) by the product over unit complex roots after clearing powers of 2. If \(p^v\mid2^n+3\) and the order of 2 does not lift through \(p^v\), the same conclusion holds with \(p^v\), since the distinct cyclotomic roots of \(X^{b'}-1\bmod p\) are simple and exactly one factor can vanish. In particular this includes \(v=2\) for a true base-2 Wieferich prime. Centering \(s\) modulo \(g\), or choosing a slightly larger residual to make \(b'\) small, can be sharper than the order-only collision bound. At an ordinary prime the lifted order generally changes, so one must not substitute the mod-\(p\) order into this higher-depth assertion.


## Simple anchors: the first wild digit needs a derivative correction

Even when the resultant vanishes to depth two, an actual square witness at the integer argument need not follow. For monic \(P\), let \(B=A^k\) and suppose modulo odd \(p\) the polynomials \(P,F\) have exactly one common root, namely \(B\), simple in \(P\). Write \(\Delta=\operatorname{Res}(P,F)\) and let \(C\ne0\bmod p\) be the resultant of \(P/(X-B)\) and \(F\) after reduction modulo \(p\). Hensel gives a root \(\alpha\) with
\[
                \alpha\equiv B-P(B)/P'(B)\pmod{p^2}.
\]
Dividing \(P\) by \(X-\alpha\) over \(\mathbb Z_p\), its other-factor resultant is a unit reducing to \(C\). Therefore
\[
             F(B)\equiv\Delta/C+F'(B)P(B)/P'(B)\pmod{p^2}.
\]
The units in this congruence can be lifted arbitrarily where they multiply a term already divisible by \(p\). In particular if \(v_p(P(B))=1\), \(F'(B)\) is a unit and \(p^2\mid\Delta\), then **\(v_p(F(B))=1\)**, so a square owner there is impossible even though the resultant alone has a square. For a single amplified shifted power, if the chosen multiplier \(a_1\) and the base and shift are units at \(p\), the exact \(p\)-adic valuation of \(F(B)\) equals that of \(A^{n_1}+c_1\) by LTE on the tame ratio. For several shifts, if all actual terms are divisible by \(p^2\) then necessarily \(F(B)\equiv0\bmod p^2\) regardless of the multipliers. This separates an actual anchored lift from a formal square factor of the norm; obtaining a useful distribution bound for the corrected digit is a further problem.


## An exact-once anchor removes every affine exception for actual squares

Let \(Q\) be a fixed primitive irreducible anchor as above. Outside a finite, effectively determined prime set, if \(p\) is an exact-once divisor of \(Q(A^k)\) and \(p^2\mid A^{n_i}+c_i\) for every \(i\), then the stronger bound (1) for \(\log p\) holds **without any exceptional affine relations**. More generally it holds whenever \(0<v_p(Q(A^k))<w\) and \(p^w\) divides every row, for any \(w\ge1\). This concerns the actual depth of the anchor, not a squarefree approximation.

In fact the norm relations in the preceding argument put every candidate exponent tuple \((q,s,a_1,\ldots,a_m)\) for a zero resultant on a unique rational line (if no candidate exists there is nothing to check). Orient its primitive integral tuple so \(q>0\). At a root \(\alpha\) of \(Q\), the ratio
\[
       \Theta=\alpha^q A^s\big/\prod_i(-c_i)^{a_i}
\]
is a root of unity if and only if an integer multiple of that primitive tuple gives a genuine root collision. This is a fixed and effective test; if the order is \(b\), then \(\varphi(b)\le\deg Q\). Multiply by that order to obtain a fixed tuple with \(\Theta=1\). It defines a fixed binomial \(F_0\) by clearing the powers and negative coefficients as in the exponent-compression argument. \(F_0\) has one nonzero constant term and one nonzero positive-degree term, so is squarefree over \(\mathbb Q\), and \(Q\mid F_0\). Any actual collision in the amplified argument imposes the same affine exponent relation for \(F_0\).

For primes outside the fixed leading coefficients, denominators, complementary resultant and unit exceptions, a hit \(p\mid Q(A^k)\) satisfies \(v_p(F_0(A^k))=v_p(Q(A^k))\). But on the affine relation the simultaneous actual row hits imply \(p^w\mid F_0(A^k)\), by taking the signed powers of their unit congruences. So a collision is impossible under the asserted strict valuation inequality. The same pigeonhole optimization as (1) now works at every exponent pattern. For a reducible anchor, an exact-once divisor belongs to precisely one multiplicity-one factor outside the finitely many pairwise resultant primes.

For the single shift \(A=2,c_1=3\), the oriented exponent \(a=a_1\) is positive when \(v_3(N_\alpha)>0\); if it is negative, one first inverts the corresponding unit congruence. In either case LTE gives the stronger equality along a colliding affine relation,
\[
                   v_p(Q(2^k))=v_p(2^n+3)
\]
at every actual tame hit outside the fixed primes (in particular exclude \(p\mid a_1\)). The proof uses the identity between the fixed binomial at \(2^k\) and the difference of the \(a_1\)-th powers of \(2^n\) and \(-3\), up to \(p\)-units. It does not imply equivalence of tame hits: a nontrivial power map may introduce extra roots. Consequently, for any fixed simple anchor an actual square divisor \(p\) still obeys \(\log p\ll_Q\sqrt{k+n}\), without exceptions. No claim is made that an unrestricted large square divisor has such a polynomial anchor.
