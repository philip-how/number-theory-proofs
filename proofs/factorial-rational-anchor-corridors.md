# Prime divisors near rational factorial indices

Fix integers $k\ge3$ and $1\le j<k$ with $2j\ne k$, and a fixed polynomial $P\in\mathbb Z[T]$. Write $D=\varphi(k)$. For primes $p\asymp X$, $p\equiv1\bmod k$, put $m=(p-1)/k$. For $0\le H=o(X)$, the number of pairs $(p,h)$ such that
$$
|h|\le H,\qquad p\mid (jm+h)!+P(jm+h)
$$
is $O_{k,P}(X^{1-1/D}(H+1)^2)$. In particular, if $H=o(X^{1/(2D)})$, almost every row $n\asymp X$ has no such prime divisor with $n=j(p-1)/k+h$, and hence no prime-square divisor of this form. The split-prime condition and the nonmiddle condition matter. This is a restricted corridor bound, not a solution to the shifted-factorial cases of Erdős #1102.

## Eliminating the first factorial

Let $K=\mathbb Q(\zeta_k)$, and fix a prime $\mathfrak p$ over $p$. Let $\chi$ be the character of order $k$ on $\mathbb F_p^\times$ whose reduction at $\mathfrak p$ is $x^m$. Put
$$
 f_i=(im)!,\qquad U_i=J(\bar\chi^i,\bar\chi)\quad(1\le i\le k-2),\qquad
 C_l=\prod_{i<l}U_i .
$$
Each $U_i$ is an algebraic integer and $U_i\bar U_i=p$, by the usual Gauss-sum identity for Jacobi sums (see, for example, [Koblitz, §2](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/800A4343A2955C7D446B69063EB07BFC/S0008439500005786a.pdf/jacobi-sums-irreducible-zeta-polynomials-and-cryptography.pdf)) (all three multiplicative characters involved are nontrivial).

At $\mathfrak p$, expand $x^{(k-i)m}(1-x)^{(k-1)m}$. Only the exponent $p-1$ contributes to the sum over $x$; its binomial index is $im$. Since $\binom{p-1-m}{im}\equiv(-1)^{im}\binom{(i+1)m}{im}$, this gives
$$
 U_i\equiv-\frac{f_{i+1}}{f_i f_1},\qquad
 f_j\equiv(-1)^{j-1}f_1^j C_j.
$$
Complementary Wilson gives $f_1f_{k-1}\equiv(-1)^{m+1}$. Eliminate $f_1^k$ to get
$$
 f_j^k C_{k-1}^j\equiv\epsilon C_j^k,\qquad \epsilon\in\{1,-1\}.
$$
For $h\ge0$, put $S_h=\prod_{a=1}^h(a-j/k)$; for $h<0$ take the reciprocal of $\prod_{a=h+1}^0(a-j/k)$. Since $n=jm+h$ lies strictly between $0$ and $p$ when $X$ is large, these factors are $p$-units in the stated range, and $n!\equiv f_j S_h\bmod p$. At a hit, $P(h-j/k)$ is nonzero modulo $p$, and
$$
 f_j\equiv\lambda=-P(h-j/k)/S_h,\qquad
 \lambda^k C_{k-1}^j-\epsilon C_j^k\equiv0\pmod{\mathfrak p}.
$$
The numerator and denominator of $\lambda$ have log heights $O_{k,P}((|h|+1)\log(|h|+2))$.

## A polynomial from the split Jacobi ideals

Each $U_i$ has valuation $0$ or $1$ at each prime over $p$, and its support relative to $\mathfrak p$ depends only on $k,i$. Indeed for $\sigma_a(\zeta_k)=\zeta_k^a$, take $a\in[1,k-1]$ coprime to $k$ and let $r\in[1,k-1]$ be the residue of $ai$. The same sum now uses exponents $(k-r)m,(k-a)m$ and is nonzero modulo $\mathfrak p$ exactly when $r+a<k$. Equality is impossible since $i+1<k$. The nonzero coefficient is a binomial coefficient with top below $p$. The support has $D/2$ places by complex conjugation, and excludes $\mathfrak p$ itself.

Choose an integral ideal $\mathfrak a$ from a fixed finite set of ideal-class representatives so that $\mathfrak p\mathfrak a=(\alpha)$. Discard the finitely many primes dividing the norms of these representatives. By multiplying $\alpha$ by a unit using a fundamental domain of the logarithmic unit lattice, arrange that each $|\sigma(\alpha)|\asymp_k p^{1/D}$. Use a fixed integral basis containing $1$ first, and write the coordinates of $\alpha$ as $x=(x_1,\ldots,x_D)$, with $|x_i|\ll_k X^{1/D}$.

For each $U_i$, divide by the monomial in the conjugates of $\alpha$ corresponding to its $D/2$ ideal factors. The quotient has a fixed fractional ideal, the inverse of the product of the corresponding conjugates of $\mathfrak a$. This ideal is principal whenever the class representative occurs, because this quotient is an actual element. After choosing its generator once, the remaining unit ranges over a finite set: compare all the absolute values $|\sigma(U_i)|=\sqrt p$ with the balanced monomial. Thus there are finitely many possible coefficients in these monomial representations of the $U_i$, depending only on $k$.

For each of those finite choices, replace the $U_i$ in $\lambda^k C_{k-1}^j-\epsilon C_j^k$ by their conjugate-coordinate monomials. Cancel their common monomial, which is a unit at $\mathfrak p$ because none of the Jacobi supports contains $\mathfrak p$. The difference of the two total degrees is $(D/2)(2j-k)$, up to the order of subtraction, so it is nonzero. After cancellation the binomial does not vanish identically on any of the hyperplanes $\sigma(\alpha)=0$: at least one monomial survives, and if both survive their degrees are different. This uses that the conjugate linear forms are independent, as given by the nonsingular embedding matrix of the basis.

Clear denominators and take the polynomial norm from $K$ to $\mathbb Q$, obtaining $G(x)\in\mathbb Z[x]$. Every conjugate permutes the coordinate hyperplanes, so $G$ is coprime over $\overline{\mathbb Q}$ to $F(x)=N_{K/\mathbb Q}(\alpha)=\prod_\sigma\sigma(\alpha)$. At a hit both $F(x)$ and $G(x)$ are divisible by $p$. The degrees are bounded in terms of $k$, and coefficient log heights are $O_{k,P}((|h|+1)\log(|h|+2))$.

## Counting by a resultant

The choice of the first basis vector makes $F(x)$ monic in $x_1$. The resultant
$$
 R(x_2,\ldots,x_D)=\operatorname{Res}_{x_1}(F,G)
$$
is nonzero, has bounded degree, and has the same order of log height by its determinant expression. Write $B\asymp_k X^{1/D}$ for the coordinate bound. If $R(x_2,\ldots,x_D)\ne0$, it has at most $O_{k,P}(1+(|h|+1)\log(|h|+2)/\log X)$ prime divisors $p\asymp X$. For any such $p$, monicity of $F$ gives at most $D$ possible $x_1\bmod p$, with at most one representative of each residue in the coordinate interval for large $X$. If $R=0$, the bounded-degree zero count gives $O_k(B^{D-2})$ tuples of the last $D-1$ coordinates. For these tuples there are $O_k(B)$ choices of $x_1$, and at most $O_k(1)$ prime divisors $p\asymp X$ of nonzero $F(x)$. The zero element $\alpha=0$ does not occur in an authentic hit.

Consequently for each fixed offset the count is
$$
O_{k,P}\left(X^{1-1/D}\left[1+\frac{(|h|+1)\log(|h|+2)}{\log X}\right]\right).
$$
Summing over $h$ gives the claimed bound. A finite list of rational slopes or fixed polynomials can be handled by adding the respective bounds, with the appropriate split congruence for each slope.

There is no control here of primes outside these bands or of the extra $p$-adic digit that decides square divisibility at a tame hit.

## Endpoint and midpoint corridors

There are elementary bounds for the two degenerate slopes not covered above. Fix a nonzero $P\in\mathbb Z[T]$ and $2\le H\le X$. The number of $X\le n\le2X$ with a prime $p>n$ dividing $n!+P(n)$ and satisfying either
$$
0\le p-n-1\le H,\qquad \text{or}\qquad |n-(p-1)/2|\le H
$$
is $O_P((H^2\log(H+2)+X)/\log X)$. Hence both corridors of width $o(\sqrt X)$ are empty of prime factors for a density-one set of rows. For prime $n$ the corresponding relative density-one conclusion holds if $H=o(\sqrt{X/\log X})$.

At the endpoint put $h=p-n-1$. Wilson's theorem gives $n!h!\equiv-(-1)^h\bmod p$, and hence
$$
p\mid P(-h-1)h!-(-1)^h.
$$
This integer is nonzero except at finitely many fixed $h$. For a constant shift $c$ the only identities are $(c,h)=(1,0),(-1,1)$.

At the midpoint put $m=(p-1)/2$, $s_p=(-1)^{m+1}$, and $D_h=(2h-1)!!$ with $D_0=1$. Wilson gives $(m!)^2\equiv s_p\bmod p$. The factors from $m$ to $m+h$ have product $D_h/2^h$ for the upward step (excluding $m$), and those from $m-h+1$ to $m$ have product $(-1)^h D_h/2^h$. It follows, respectively for $n=m+h$ and $n=m-h$, that $p$ divides the numerator of
$$
4^h P(h-1/2)^2-s_pD_h^2
\quad\text{or}\quad
P(-h-1/2)^2D_h^2-s_p4^h.
$$
Multiplication by $2^{2\deg P}$ clears all denominators. Since $D_h/2^h$ grows faster than any polynomial, these expressions can vanish identically only for finitely many fixed offsets. For constant $c$, the identities are $n=m,\,|c|=1,\,s_p=1$ and $n=m-1,\,|c|=2,\,s_p=1$: for $h>0$ the upward expression cannot be zero by parity, and for $h\ge2$ the odd integer $D_h>1$ prevents a downward identity.

Each nonzero integer collected at offset $h$ has logarithmic size $O_P((h+1)\log(h+2))$. Its prime divisors $p>X$ each cost at least $\log X$, and $p$ determines $n$ once the offset and side are fixed. Summing gives the $H^2\log(H+2)/\log X$ term. Identity offsets prescribe finitely many affine prime forms $p=n+h+1$ or $p=2n+1\pm2h$, giving $O_P(X/\log X)$ rows. On prime rows those forms have nonzero constant terms, so the two-linear-form Brun sieve reduces the identity loss to $O_P(X/\log^2 X)$. Combining with the nonidentity count proves the stated relative prime-row bound.

The identity offsets for constant shifts admit exact square-lift criteria. Write $W_p=((p-1)!+1)/p$. The endpoint cases $n=p-1,\ c=1$ and $n=p-2,\ c=-1$ require respectively $W_p\equiv0$ and $W_p\equiv1\bmod p$. For the midpoint identities $p\equiv3\bmod4$, put $H_m=\sum_{j=1}^m j^{-1}\bmod p$. Pairing the terms of $(p-1)!$ gives
$$
(p-1)!\equiv(-1)^m(m!)^2(1-pH_m)\pmod{p^2}.
$$
Hence $(m!)^2\equiv1+p(H_m-W_p)$ and $((m-1)!)^2\equiv4[1+p(H_m-W_p+2)]\bmod p^2$. At $n=m,\ c=\pm1$ the lift holds exactly when $m!\equiv-c\bmod p$ and $W_p\equiv H_m\bmod p$. At $n=m-1,\ c=\pm2$ it holds exactly when $(m-1)!\equiv-c\bmod p$ and $W_p\equiv H_m+2\bmod p$. Here $H_m\equiv-2(2^{p-1}-1)/p\bmod p$ by expanding $2^p$ modulo $p^2$. These are exact conditions, not rarity estimates for Wilson quotients.

### Simultaneous square-root-width clearance for unit shifts

Fix \(c=\pm1\) and \(0<C<2/\sqrt3\). For \(X\le n\le2X\), the fraction having no prime factor \(p>n\) of \(n!+c\) in either \(p-n\le C\sqrt X\) or \(|p-2n|\le C\sqrt X\) is at least \(1-3C^2/4-o(1)\).

At the endpoint each offset \(h\le C\sqrt X\) contributes at most \(\log|c h!-(-1)^h|/\log X\) primes unless it is an identity offset; these contribute \(O(X/\log X)\) rows. Since \(\sum_{h\le L}h\log h=(1/2+o(1))L^2\log L\), the endpoint costs at most \((C^2/4+o(1))X\) rows. At the midpoint both offset sides and both signs \(s_p\) give \(p\mid D_h^4-16^h\), a nonzero integer for \(h>0\) with logarithmic size \((4+o(1))h\log h\). Each prime gives at most two rows at that offset. Here \(h\le(C\sqrt X+1)/2\), so the sum is at most \((C^2/2+o(1))X\). The offset \(h=0\) only contributes \(O(X/\log X)\) because \(p=2n+1\). Adding both costs proves the claim, excluding first powers and therefore also squares throughout these two corridors.


### Sharper unit-shift constant from midpoint pair compatibility

For each fixed \(c=\pm1\), at most
\[
                    (3C^2/2+D^2/4+o(1))X
\]
rows \(1\le n\le X\) can have a prime divisor \(p>n\) of \(n!+c\) with either \(|n-(p-1)/2|\le C\sqrt n\) or \(0\le p-1-n\le D\sqrt n\). This improves the midpoint coefficient from 2 to \(3/2\) in the same offset scale, not the square-root width scale itself. In the preceding common \(p-n,\ |p-2n|\) scale on a dyadic block, the sum of the two coefficients instead becomes \(C^2/4+3C^2/8=5C^2/8\).

Discard \(n<X/(\log X)^2\) at negligible total cost. At midpoint offset \(h\ge1\), both candidate rows \(m+h,m-h\), \(m=(p-1)/2\), force
\[
                        p\mid D_h^2-s_p4^h
\]
for their sign class \(s_p=(-1)^{m+1}\), since \(c^2=1\). But their factorial product is \((-1)^h s_p\bmod p\). They therefore cannot **both** hit the same fixed shift when \((-1)^h s_p=-1\). For each \(h\) the two prime buckets have row multiplicities bounded by 1 and 2, not 2 and 2. Each nonzero integer in a bucket has logarithmic height at most \(2h\log(2+h)+O(h)\). Count its prime divisors by dividing by \(\log X-O(\log\log X)\) and sum over \(h\le C\sqrt X\), which gives the midpoint constant \(3C^2/2\). The central offset costs \(O(X/\log X)\). The endpoint argument above gives \(D^2/4\) using log height \(d\log(d+2)+O(d)\) for offset \(d\). These are actual first-power exclusions and hence exclude squared prime owners as well.

### A sharper midpoint bound for actual squares

For \(1\le n\le X\), at most \((C^2+o(1))X\) rows admit **either** unit shift \(c\in\{1,-1\}\) and an actual divisor \(p^2\mid n!+c\) with \(p>n,\ |n-(p-1)/2|\le C\sqrt n\). In particular, for either fixed sign the combined midpoint and endpoint square loss is bounded by \((C^2+D^2/4+o(1))X\) in the offset scales of the preceding result. If one wants both signs cleared, the combined bound is \((C^2+D^2/2+o(1))X\).

To see the saving, fix \(h\ge1\) and \(m=(p-1)/2\). A prime hitting either midpoint row must divide \(D_h^2-s_p4^h\), as above. If **both** mirrored rows admit actual square divisors at this same \(p\), with signs not necessarily equal, then
\[
 \frac{(m+h)!}{(m-h)!}\equiv (-1)^h\frac{D_h^2}{4^h}\pmod {p^2}.
\]
This is an exact congruence from pairing the \(2h\) factors whose partners sum to \(p\). The two square contacts would make the left side a sign modulo \(p^2\), and its already known residue modulo \(p\) fixes that sign to \((-1)^h s_p\). Consequently \(p^2\mid D_h^2-s_p4^h\). A bucket prime therefore contributes at most \(v_p(D_h^2-s_p4^h)\) row incidences for the union of signs, counting one or two incidences as appropriate. Sum the logarithmic heights of the two nonzero bucket integers, now with this valuation weight rather than doubling the distinct-prime count. Since each height is at most \(2h\log(2+h)+O(h)\) and \(h\le C\sqrt X\), the resulting count is at most \((C^2+o(1))X\). Discarding \(n<X/(\log X)^2\) and central offset zero costs \(o(X)\) as before. At the endpoint each fixed sign still uses its first-power bound; summing the two separate signs gives the stated union estimate. This leaves other square owners unrestricted.

### Exact batch checking without scanning the interior

For a fixed block \(X\le n\le2X\) and offset cap \(H\le\sqrt X\), these endpoint and midpoint tests can be implemented in \(\widetilde O(X+H^2)\) bit operations (logarithmic factors suppressed) without evaluating the factorial sequence separately at every candidate prime. Use primes \(p\in[X,4X+2H+2]\), which contains every possible corridor owner, and the nonzero integer markers from the formulas above. Their combined bit length is \(O(H^2\log(2H))\), and the prime product has \(O(X)\) bits. Handle the finitely many possible identity offsets by enumerating their primes separately.

1. Build a product tree of the markers and a product tree of the primes. At the marker root compute the gcd with the squarefree prime product. Pass each node's gcd downward by taking its gcd with the two child products; duplication across children is allowed. This gives every marker's squarefree candidate divisor. At each level their combined bit length is bounded by the marker-product bit lengths at that level.
2. Split the candidate divisors along the prime product tree. At each node, simultaneously reduce its left prime product modulo all candidate divisors carried at that node using a remainder tree (the moduli need not be coprime). A gcd splits each candidate into its left part and an exact-quotient right part. Retain both parts with their marker label, omitting ones. The carried bit mass at a level is bounded by the sum of the original candidate bit lengths; the prime products at each level have total size \(O(X)\). Translate leaves to candidate \((p,n)\) and filter the side, prime class, and height constraints.
3. At each row cutpoint \(n\), use as modulus the product of \(p^2\) over its remaining candidate primes. A prefix accumulating remainder tree on the factors \(1,\ldots,2X\) returns \(n!\) modulo its row modulus. Test \(n!\equiv-c\bmod p^2\) directly. The total modulus length is still \(O(X+H^2\log(2H))\); the total factor length for the prefix tree is \(O(X\log X)\).

All products, divisions and comparisons in this method are exact. The modular candidate tests need not be sufficient: the last step supplies the actual lifts, and the necessary marker conditions guarantee that no corridor witness is lost. The same algorithm checks depth \(e\ge2\) using \(p^e\) in the last step. It does not make the unrestricted interior search quasi-linear.
