# Square-part bounds for individual dyadic cyclotomic layers

*Research note, 16 December 2026. AI-assisted derivation; no priority claim. A square divisor far below the square-root scale is not ruled out.*

Write \(\operatorname{sf}(A)\) for the product of the primes of odd valuation in \(A>0\). For every odd prime \(r\), \(k\ge1\), \(s\ge0\), put \(N=2^s r^k\). Then, with an absolute implied constant,
\[
 \operatorname{sf}\bigl(\Phi_{2N}(2)\bigr)\gg N^2.
\]
Also \(\operatorname{sf}(\Phi_{r^k}(2))\gg r^{2k}\). In particular, **every** square divisor \(B^2\) of the individual layer has \(B\ll\sqrt{\Phi_{2N}(2)}/N\), and similarly for the minus layers. This is distinct from estimates for the whole value \(2^N\pm1\), where a lower bound can come from earlier layers.

For any fixed odd radical \(R\), the same layer estimates hold with a constant depending on \(R\), uniformly for odd \(u\) with \(\operatorname{rad}(u)=R\) and \(N=2^s u\). The proof also allows \(R\) to grow: for \(\epsilon>0\), \(R\) large and \(N\ge R^{2+\epsilon}\), it gives \(\operatorname{sf}(\Phi_{2N}(2))\gg_\epsilon N^2/R^{2+\epsilon}\), and the corresponding assertion for odd minus indices.

## 1. Exact signatures and a correlation

Write \(M_j=2^j-1\) and \([x]_j\) for the centered residue modulo \(j\). The [Lenstra inverse identity, as recorded by Granville](https://arxiv.org/pdf/1212.6306), says \((M_a/M_j)=\operatorname{sgn}([a^{-1}]_j)\) for coprime positive \(a,j\), with the evident convention at \(j=2\). It follows directly by reciprocity: both Mersenne numbers with index above 1 are 3 modulo 4, and reducing the exponent reduces the Mersenne residue, so the Jacobi sign is the parity of Euclidean divisions until remainder 1. The sign of the least-absolute inverse has the same parity. Consequently, for odd \(j>1\),
\[
 (1+2^a\,/\,M_j)=(-1)^{[a^{-1}]_j};
\]
divide the identity for \(M_{2a}\) by that for \(M_a\).

For the plus sign take \(a\) odd and coprime to \(N\). Reciprocity gives
\[
 (1-2^a\,/\,(2^N+1))=(2^N+1\,/\,M_a).
\]
If \(t=[N^{-1}]_a\), the last symbol is \((-1)^t\), with the case \(a=1\) read directly. Write \(Nt=1+aj\) with \(|j|<N/2\). For odd \(N>1\) the result is \(-(-1)^{[a^{-1}]_N}\). For even \(N>2\), put \(w=[a^{-1}]_{2N}\). Then \(t\) is even precisely when \(j\equiv-w\bmod 2N\), or equivalently \(|w|<N/2\). Thus the even-color bit is \(h(w/(2N))\), with \(h(z)=\operatorname{sgn}\cos(2\pi z)\).

For odd \(m>1\) put \(f_m(z)=(-1)^{\operatorname{round}(m\langle z\rangle)}\), with \(\langle z\rangle\) the centered fractional part. Off the breakpoints, \(h(z)h(mz)=f_m(2z)\). Compare the signature at \(a\) and \(ma\), using \(y=[(ma)^{-1}]_N\) (or its lift modulo \(2N\) in the even-color calculation). At a single level the resulting factor is \(f_m(y/N)\). This follows from the even-color formula, or in the odd case by comparing the parity of \(y\) and the centered residue of \(my\), since \(m,N\) are both odd. For the cyclotomic layer with prime-power odd part \(r^k\), division by its parent gives
\[
 f_m(y/N)f_m(ry/N).
 \tag{1}
\]
The minus case uses \(N=r^k\) and the symbols with numerator \(1+2^a\). A constant parent makes only the first factor relevant.

Write \(D\) for the parity kernel of the layer. On the other hand, the same correlation is \(\chi_D(P_m(2^a))\), with \(\chi_D\) the Jacobi character and
\[
 P_m(x)=\frac{1-x^m}{1-x}\quad\text{for plus},\qquad
 P_m(x)=\frac{1+x^m}{1+x}\quad\text{for minus}.
\]
This uses the product of the two signature numerators and cancellation of a square. The cancelled factors are units at all relevant primes: the tested exponent is coprime to the odd part of the rank and is odd in the plus case.

## 2. Weil completion turns correlation into height

[Granville, Theorem 1](https://arxiv.org/pdf/1212.6306#page=2) supplies a primitive prime of odd valuation in every layer in question, apart from the bounded exception \(\Phi_6(2)\). A primitive \(p\) has order \(2N\) in plus or \(N\) in minus, so \(p\ge2N+1\) in either case. If there are two primitive primes of odd valuation, the bound \(D\gg N^2\) is immediate. Otherwise \(D\) has just one primitive factor and at most one imprimitive factor. Indeed an imprimitive prime must divide the index, and its order is the index with that prime's full power removed, so it must be the greatest prime dividing the index.

For each \(p\mid D\), complete a sum of \(\chi_p(P_m(x))\) against any multiplicative character on \(\mathbf F_p^\times\). The Weil bound is \(O(m\sqrt p)\) when \(p\nmid m\): \(P_m\) has distinct nonzero roots, and multiplying by a character of \(x\) does not change the odd multiplicity of those roots in the quadratic twist. The bounded exceptional primes for a fixed choice of \(m\) can instead be estimated trivially. The CRT factors the complete sums over \(D\). The diagonal orbit \(2^a\bmod D\) has exact size \(2N\) in plus or \(N\) in minus, since \(D\) contains a primitive prime. In plus take the odd-exponent coset; exclude exponents divisible by a prime of the odd radical \(R\) by inclusion–exclusion. Completing each coset sum by the characters of its quotient group bounds the total correlation by
\[
 O\bigl(2^{\omega(R)}m^2\sqrt D\bigr)
 \tag{2}
\]
in the only relevant case of at most one primitive and one imprimitive factor. The uniform assertion only uses a bounded list of \(m\)'s.

## 3. Nonzero correlation means

For \(r>3\), take \(m=3\). Here \(f_3=2\mathbf1_{|\langle z\rangle|<1/6}-1\). Counting interval intersections gives
\[
 \int_0^1 f_3(z)f_3(rz)\,dz=
 \begin{cases}
 (r+8)/(9r),&r\equiv1\bmod 6,\\
 (r-8)/(9r),&r\equiv-1\bmod 6 .
 \end{cases}
\]
For example, the intersection of the centered interval with its preimage has measure \((r+2)/(9r)\) in the first case and \((r-2)/(9r)\) in the second; expand the product of the two indicator expressions. These means are bounded away from zero. For \(r=3\) use \(m=5\): rewriting via \(h(z)h(mz)\) makes the integral symmetric in \(r,m\), so it is the value \(-1/15\) for \(r=5,m=3\).

The discrete unit sampling of (1) has discrepancy \(O(r)\): there are \(O(r)\) intervals of constancy and the exclusions are parity and multiples of one prime. Thus for \(k\ge2\), sufficiently large \(s\), or bounded \(r\) and growing \(N\), the correlation has magnitude \(\gg N\). More formally, first choose a fixed sufficiently large cutoff \(S\) for \(s\); below it, take \(r\) large when \(k\ge2\), and for the finitely many remaining primes take \(N\) large. In the odd prime-exponent cases only the nonconstant top signature remains; \(f_3\) has mean \(-1/3\). For \(k=1,\ 1\le s<S\), choose \(m=1+2^{s+1}\); then \(ma\equiv a\pmod{2^{s+1}}\), so the parent correlation is exactly one, including the small parent of exponent 2. The top mean is \(\int_0^1 f_m=(-1)^{(m-1)/2}/m\ne0\), and discrepancy is \(O_S(1)\) since there are only \(O_S(1)\) excluded multiples \(r\). Bounded exponents can be absorbed in the constant. Equation (2) proves the prime-power statements.

For any fixed odd radical \(R>1\), choose odd \(m>1\) coprime to \(R\). The Möbius product over the layers gives correlation \(\prod_{d\mid R}f_m(dy/N)\) as soon as all parent levels exceed the bounded exceptional levels. Its mean is nonzero: all breakpoints lie on the grid \(1/(2mR)\); the function is even, and the half interval \((0,1/2)\) consists of the odd number \(mR\) of such cells, each contributing its length with sign \(\pm1\). Hence the absolute mean is at least \(1/(mR)\). Unit sampling gives discrepancy \(O_{m,R}(1)\) for fixed \(R\), proving the fixed-radical bound. More quantitatively the number of breakpoints is \(O(mR2^{\omega(R)})\), and inclusion–exclusion costs at most another \(2^{\omega(R)}\) in discrepancy. The unit sample has at least \(\gg N/2^{\omega(R)}\) entries. Take \(m\) the least odd prime outside \(R\), so \(m\ll\log(2R)\). If \(N\gg m^2R^2 8^{\omega(R)}\), the correlation has magnitude \(\gg N/(mR2^{\omega(R)})\). By (2) this gives
\[
 D\gg \frac{N^2}{m^6 R^2 16^{\omega(R)}}.
\]
As \(16^{\omega(R)}=R^{o(1)}\), the stated varying-radical version follows.

## Consequence for a whole value on a fixed radical

For \(u\) of fixed odd radical \(R\), use the result in every divisor layer \(d\mid u\). There are only finitely many possible radicals of these layers. The seed \(d=1\) also has the needed bound: for the large even exponents its single \(f_3\) signature has mean \(-1/3\), and (2) applies; small exponents cost only a constant. Remove primes in \(R\) from each parity kernel, at a fixed multiplicative cost. The remaining primitive primes from different layers are distinct and retain their valuations in the whole term by LTE, since they do not divide \(u\). Multiplying their contributions gives
\[
 \log\operatorname{sf}(2^{2^s u}+1)
 \ \ge\ \tau(u)\bigl(2s\log2+\log u-O_R(1)\bigr).
\]
This restricts square divisors near the square root of the whole value on these rows. It does not remove the last, smaller Wieferich square witnesses.

## Rough squarefree indices and the quadratic almost-prime slice

For any fixed \(\eta>0\) and integer \(t\ge1\), consider odd squarefree \(u\le X\) with at most \(t\) prime factors, all at least \(X^\eta\). Apart from \(O_{\eta,t}(X^{1-\eta}(\log X)^t)\) exceptions,
\[
 \operatorname{sf}(\Phi_{2^{s+1}u}(2))\gg_t (2^s u)^2
\]
simultaneously for all \(s\ge0\). For the actual quadratic almost-prime parameters \(u=4M^2j^2+1\), \(j\le X\), on which \(u\) is prime or a product of two primes both tending uniformly to infinity, the exceptional count can be improved to \(O_M(\log X)\), provided the roughness cutoff tends to infinity. Bounded initial parameters may be omitted. This can be imposed on the [quadratic ordinary-square-free rows](quadratic-almost-prime-ordinary-squarefree-powers.md).

To see this, put \(N=2^s u\). For large \(s\) the signature correlation is \(\prod_{d\mid u} f_3(dy/N)\). Replace each \(f_3\) by a bounded Fejér polynomial of fixed degree \(K\), with \(L^1\)-error sufficiently small in terms of \(t\). The projected unit samples, before deleting those divisible by primes of \(u\), are equally spaced grids of length at least \(N/(2d)\) at each factor. Choose a fixed \(S\) sufficiently large that for \(s\ge S\) even the shortest grid gives small error from the \(L^1\)-limit, and that \(K\sum_{d\mid u}d<N/2\). This is possible since \(u\) has a bounded number of divisors. The deleted nonunit proportion is \(O(t/X^\eta)\), or \(o(1)\) on the rough quadratic slice. For \(s<S\), choose \(m=1+2^{s+1}\), cancelling the seed's signature exactly by exponent periodicity. Use \(f_m\) for the remaining factors, with \(d<u\). Here all remaining grids grow with the smallest prime factor, and \(K\sum_{d\mid u,d<u}d<N/2\) eventually. At \(s=0\) the seed is constant and any fixed odd test multiplier, such as \(3\), works.

In each case, the product's mean on the full grid is its constant Fourier term: the remaining frequencies cannot be nonzero multiples of the grid length. It equals the product of the nonzero individual means, unless a nontrivial relation
\[
 \sum_{d\mid u} k_d d=0,\qquad |k_d|\le K
\]
occurs (with absent factors assigned coefficient zero). The constants and cutoff can be chosen successively: first handle \(f_3\) and large \(s\), fixing \(S\), then choose the finitely many smaller-color approximations. The relation is a nonzero multiaffine polynomial in the prime factors of \(u\). In a dyadic box for these primes it has \(O_t\) times the volume divided by the smallest side integer zeros, by induction on the variables. There are \(O((\log X)^t)\) boxes and each relevant box has volume \(O_t(X)\) and smallest side \(\gg X^\eta\). This gives the first exceptional count. Outside it, the correlation is \(\gg_t N\) in magnitude, so (2) applies with a bounded number of factors and test multiplier from a fixed finite list.

On the quadratic slice with \(u=rt\), the coefficient of \(rt\) in any relation must vanish when both prime factors grow, because \(rt\) dominates bounded multiples of \(r+t+1\). A remaining relation has the form \(a r+b t=c\) with bounded integers \(a,b,c\), and both \(a,b\ne0\) for large factors. Together with \(rt=4M^2j^2+1\) it implies
\[
 (2ar-c)^2+16abM^2j^2=c^2-4ab .
\]
For \(ab>0\) there are only bounded solutions. For \(ab<0\), the right side is positive and fixed, and this is a generalized Pell equation, or a finite factorization if the discriminant is a square. It gives \(O_M(\log X)\) solutions on summing the finitely many relations. The prime case was established earlier in the note.
