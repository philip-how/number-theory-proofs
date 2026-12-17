# Large shifted-power divisors cannot have a short quadratic order label

*AI-assisted proof note. This is a pointwise restriction on actual divisors with a specified order relation, not a restriction on generic isolated square divisors.*

Fix \(s\in\{3,-3\}\), a quadratic \(Q(T)=aT^2+bT+c\) with integer coefficients and \(a\ne0\), and a constant \(C>0\). Uniformly as \(n\to\infty\), if
\[
  p^e\mid 2^n-s,\qquad
  Q(n)\equiv j\pmod{\operatorname{ord}_{p^e}(2)},\qquad |j|\le Cn ,
\]
then
\[
  e\log p=o(n).
\]
In particular, an exponentially large prime divisor cannot have such a label even at the tame order \(e=1\). Exact relations covered include a tame involution \(n^2\equiv1\) and \(n^2-n+1\equiv0\). The statement does not say that a prime divisor must have any such label. It also follows from the [stronger general lifted-order bound](shifted-powers-required-lifted-order.md), since a short quadratic label forces the order to divide the nonzero integer \(Q(n)-j=O(n^2)\). Below is an alternative proof using only the gcd theorem.

## Proof

The congruence implies, after clearing negative exponents using units at \(p\),
\[
  2^c s^{an+b}\equiv2^j\pmod{p^e}.
\]
Indeed \(2^{n^2}\equiv s^n\) and \(2^n\equiv s\bmod p^e\). Neither 2 nor 3 divides \(2^n-s\) for \(n\ge1\). Use the outside-\(S\) gcd bound on the \(S\)-unit point \((2^n,s^n,2^j)\), with \(S=\{2,3,\infty\}\), and the coprime Laurent polynomials
\[
 X-s,\qquad 2^c s^bY^a-Z.
\]
Multiplication by coordinate monomials clears negative powers and does not change outside-\(S\) valuations, or cause a common factor here. The height is \(O_C(n)\). By the [Corvaja–Zannier–Levin gcd theorem, as stated in Levin–Wang, Theorem 1.13(1)](https://www.degruyterbrill.com/document/doi/10.1515/crelle-2019-0033/html), any counterexample sequence with \(e\log p\ge\eta n\) for fixed \(\eta>0\) has an infinite subsequence in one fixed translate of a proper algebraic subgroup of the torus.

Some nontrivial monomial is constant on that translate. Its valuation at 3 forces the exponent of \(s^n\) to be zero on the unbounded subsequence. Taking the valuation at 2 then gives an affine relation \(u n+v j=t\) with \(u,v,t\) fixed integers and \(v\ne0\). Restrict to one residue class to write \(n=q m+n_0\) and \(j=a_0 m+j_0\), with \(q>0\) and all other parameters fixed integers.

Now use the same gcd theorem on the pair of \(S\)-units \((2^m,s^m)\) with Laurent polynomials
\[
 2^{n_0}X^q-s,\qquad
 2^c s^{a n_0+b}Y^{a q}-2^{j_0}X^{a_0}.
\]
They are coprime: every non-coordinate factor of the first fixes \(X\) to a nonzero value, and the second then still depends nontrivially on \(Y\). Clear negative exponents without introducing a common coordinate factor. No proper subgroup translate contains infinitely many of these pairs, since a constant monomial relation would separately have zero exponent on \(s^m\) by the 3-adic valuation and on \(2^m\) by the 2-adic valuation. With the height again \(O(n)\), the outside-\(S\) gcd bound contradicts \(e\log p\ge\eta n\). This proves the assertion.
