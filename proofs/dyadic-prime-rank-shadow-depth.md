# Later cyclotomic layers of a primitive prime in signed dyadic powers

*AI-assisted proof note. These results track actual prime factors and their \(p\)-adic digits in later layers. They do not bound primitive Wieferich factors that have not yet reappeared.*

Let \(B=2^s\), \(r\) an odd prime, and \(p\) a prime of exact order \(2Br\) for 2. Then \(p\mid 2^{Br}+1\). The corresponding odd-minus case is \(B=1\) with exact order \(r\). The later layers containing \(p\) nonprimitively occur precisely at exponents \(Brp^j\), \(j\ge1\), and contain it to valuation one in the cyclotomic factor. Its initial multiplicity \(e\) remains in the first primitive layer. This is the cyclotomic valuation formula from Möbius inversion and lifting the exponent: at a multiple \(f m\) of the original order \(f\), the constant valuation cancels and the divisor sum of \(v_p\) gives one for a positive power of \(p\), zero otherwise. The later layer has no other imprimitive prime, since \(p>r\) and another candidate would have to be \(r\), whose old order cannot contain \(p\).

## Few exponents belong to these later layers

For fixed \(j\ge1\), across all dyadic \(B\) the number of exponents \(Brp^j\le X\) in these later layers is
\[
 O_j(X^{2/(2j+1)}/(\log X)^2).
 \tag{1}
\]
The bound does not require \(e\ge2\). Write \(u=Br\), \(R=X^{1/(2j+1)}\). The set of \(u\)'s up to \(R\) has size \(O(R/\log R)\) by summing prime counts over \(B\). For each such \(u\) there are \(O(u/\log u)\) potential primes, since \(p\ge2u+1\) and they divide \(2^u+1\). Thus \(u\le R\) costs \(O(R^2/\log^2 R)\). Fix \(1/(2j+1)<a<1/(j+1)\). For \(R<u\le X^a\), apply Brun–Titchmarsh to \(p\equiv1\bmod2u\), \(p\le(X/u)^{1/j}\). The log of the quotient of the bound by the modulus is \(\gg_j\log X\), and \(\varphi(2u)\asymp u\), so the sum is at most
\[
 O_j\!\left(\frac{X^{1/j}}{\log X}
                  \sum_{u>R,\ u=2^s r}u^{-1-1/j}\right)
   =O_j(X^{2/(2j+1)}/\log^2 X).
\]
Here use the same count of \(u\)'s and partial summation. For larger \(u\), \(p\le X^{(1-a)/j}\), and each \(p\) fixes \(u\) by its order. This is smaller by a power of \(X\). The minus case has the same condition \(p\equiv1\bmod2r\), and the proof is unchanged. Summed over all \(j\ge2\) the bound is \(O(X^{2/5}/\log^2 X)\), since \(j\ge3\) restricts \(p\le X^{1/3}\) and each \(p\) has only \(O(\log X)\) possible \(j\). Partial summation implies that the upper density of exponents divisible by one of the later exponents \(>Y\) is \(O(Y^{-1/3}/\log^2Y)\), or \(O(Y^{-3/5}/\log^2Y)\) for \(j\ge2\). Thus cleanliness of later layers is compatible with primitive square witnesses at every early prime rank.

## Exact normalized \(p\)-adic digit

Set \(A=2^B,\sigma=1\) for plus, and \(A=2,\sigma=-1\) for minus. Let \(C_j=\Phi_{2rp^j}(A)\) in the plus case, \(C_j=\Phi_{rp^j}(2)\) in the minus case. Put
\[
 e=v_p(A^{p-1}-1)=v_p(A^r+\sigma),\quad
 c=(A^{p-1}-1)/p^e\bmod p,\quad k=e+j-1.
\]
Then
\[
 \frac{C_j/p-1}{p^k}\equiv
       c\left(\frac r2-\frac A{A+\sigma}\right)\pmod p .
 \tag{2}
\]
Indeed the cyclotomic factor has the product expression
\[
 C_j=\frac{x^p+\sigma}{x+\sigma}
          \frac{y+\sigma}{y^p+\sigma},\qquad
 x=A^{rp^{j-1}},\quad y=A^{p^{j-1}}.
\]
With \(\epsilon=x+\sigma\), lifting the exponent and expansion of \(x^{p-1}\) give \(\epsilon/p^k\equiv \sigma r c\pmod p\). Expand the first factor by the binomial theorem and divide by \(p\): modulo \(p^{k+1}\) this is \(1-\sigma(p-1)\epsilon/2\), or \(1+p^k r c/2\). The last term \(\epsilon^{p-1}/p\) is harmless since \(p\ge5\). For the second factor use \(y^p=y (A^{p-1})^{p^{j-1}}\) and \(y\equiv A\bmod p\) to get \(1-p^k A c/(A+\sigma)\). Multiplication proves (2). The coefficient is nonzero for fixed \(B\) and large \(r\): in the plus case \(p\mid(A+1)r-2A\) would give \((A+1)r-2A=t(1+2Br a)\) with bounded positive \(t\), forcing \(r\le2A+t\). In the minus case the numerator is \(r-4\), nonzero modulo \(p>r\). Therefore the depth in (2) is then exact. In particular the normalized quotient is a local square at \(p\), so this prime alone does not force an additional primitive factor of odd valuation.

Other local tests do force odd valuation in specified cases. In the odd-minus case and in the plus cases \(B=1,2\), \(C_1\) is respectively \(7,3,5\bmod8\), while \(C_j\equiv1\bmod8\) for \(j\ge2\), by the product expression. The order condition gives \(p\equiv1\) or the corresponding \(7,3,5\bmod8\). If \(p\equiv1\) the first quotient \(C_1/p\) is nonsquare, otherwise every \(C_j/p\) with \(j\ge2\) is nonsquare. In any plus color, if an odd prime \(q\mid A+1\) has \((p/q)=-1\), all \(C_j/p\) are nonsquares, because \(C_j\equiv\Phi_{rp^j}(1)=1\bmod q\). An odd-valuation prime in these quotients is primitive in its layer. It need not have valuation exactly one.

## Successor prime exponents

Use the original witness \(p\) itself as a new exponent. For a power of two \(A_0\) in the plus case, or \(A_0=1\) in the minus case, put
\[
 D=\frac{2^{A_0p}+\sigma}{2^{A_0}+\sigma}.
\]
All these denominators are units at \(p\), because its old order has odd prime part \(r\). Expansion of \((2^{p-1})^{A_0}\) gives
\[
 v_p(D-1)=e,\qquad
 \frac{D-1}{p^e}\equiv\frac{A_0\,2^{A_0}}{2^{A_0}+\sigma}
                         \frac{2^{p-1}-1}{p^e}\pmod p .
\]
Each prime \(q_i\) of \(D=\prod_i q_i^{f_i}\) is primitive there and \(q_i\equiv1\bmod p\). A unique minimum of \(v_p(q_i-1)+v_p(f_i)\) must equal \(e\); a lower minimum requires at least two factors and cancellation of their leading residues. For fixed \(A_0\) and large \(p\), \(f_i<p\), so for an original Wieferich witness \(D\) cannot have exactly one prime \(q_i\equiv1\bmod p\) but not \(\bmod p^2\). This does not preclude cancellations among multiple factors, and therefore does not rule out the original squared witness.
