# Wilson quotient constraints at rational factorial cutoffs

This note gives exact normalizations and simultaneous-contact restrictions for actual shifted factorials. It does not show infinitely many primes in any prescribed Wilson-quotient atom. Research and proof drafting were AI-assisted.

## The normalization at all depths

Let $D\ge2$ be fixed and $p>D$ an odd prime. Set $m_j=\lfloor jp/D\rfloor$ for $1\le j<D$, and $h_a=\lfloor Da/p\rfloor$ for $1\le a<p$. Put
$$
 B_D=\prod_{j=1}^{D-1}(-1)^{m_j}\binom{p-1}{m_j}.
$$
The exponent with which $1-p/a$ enters this product is $D-1-h_a$. Since $\prod_{a<p}(1-p/a)=1$, it follows that $B_D=\prod_{a<p}(1-p/a)^{-h_a}$ exactly. Another exact product, from the permutation $a\mapsto Da\bmod p$, is $\prod_{a<p}(1-p h_a/(Da))=D^{-(p-1)}$. Thus the $p$-adic logarithm is
$$
 \log_p\!\left(\frac{B_D}{D^{D(p-1)}}\right)
 =\sum_{\ell\ge2}\frac{p^\ell}{\ell}
       \sum_{a=1}^{p-1}\frac{h_a-h_a^\ell/D^{\ell-1}}{a^\ell}.
 \tag{1}
$$
The linear term cancels identically. This is a convergent expansion and can be truncated at any fixed $p$-power precision.

The complementary cutoffs satisfy $m_j+m_{D-j}=p-1$. Therefore
$$
 \left(\prod_{j=1}^{D-1}m_j!\right)^2
 =(-1)^{(p-1)(D-1)/2}\frac{((p-1)!)^{D-1}}{B_D}.
 \tag{2}
$$
With $W_p=((p-1)!+1)/p$, $q_p(D)=(D^{p-1}-1)/p$, reduction modulo $p^2$ gives the sign $\sigma_D=(-1)^{(p+1)(D-1)/2}$ times $1-p[(D-1)W_p+Dq_p(D)]$. If all cutoffs are square contacts for fixed nonzero integer offsets $c_1,\ldots,c_{D-1}$, ordinary reduction already forces $\sigma_D=1$ and $\prod c_j^2=1$ for sufficiently large $p$. Then the square-depth condition is the necessary atom
$(D-1)W_p+Dq_p(D)=0\bmod p$. For two distinct denominators $D=a^u,E=a^v$ that are powers of one fixed base $a$, simultaneous complete contact systems force $W_p=q_p(a)=0\bmod p$, since $q_p(a^u)=u q_p(a)\bmod p$ and $u a^u/(a^u-1)$ is strictly increasing in $u>0$.

At depth three (for $p>3$), (1) gives
$$
 B_D\equiv D^{D(p-1)}
 \left(1+\frac{p^2}{2D}\sum_{a<p}\frac{h_a(D-h_a)}{a^2}\right)\pmod {p^3}.
$$
For $D=2$ the correction is zero, by reflection and the vanishing full inverse-square sum. For $D=4$ it is $-p^2 H^{(2)}_{\lfloor p/4\rfloor}/2$, where $H^{(2)}_m=\sum_{i\le m}i^{-2}$; the reflection-paired quartile sums are $S_0,S_1,S_1,S_0$ with $S_1=-S_0$. Consequently complete systems at both $D=2,4$ at depth three force $q_p(2)\equiv p H^{(2)}_{\lfloor p/4\rfloor}/4\bmod p^2$ and $W_p\equiv-p H^{(2)}_{\lfloor p/4\rfloor}/2\bmod p^2$. Indeed, writing $q_p(2)=pQ,\ W_p=pW$ after the depth-two constraints, equations (1)–(2) give $W+2Q=0$ and $3W+8Q-H^{(2)}_{\lfloor p/4\rfloor}/2=0\bmod p$.

## Complementary cutoffs can barely move

Fix a rational slope $0<\alpha<1$ and write $m=\lfloor\alpha p\rfloor,\ m'=p-1-m$. Let $f=\alpha p-m=a/b\in(0,1)$ in lowest terms; there are finitely many such fractions, since $\alpha$ is fixed and $p$ is large. Consider actual rows $n=m+h,\ n'=m'+k$, and $H=h+k$. Suppose both are contacts even at the first digit, $p\mid n!+c_1,n'!+c_2$, for fixed nonzero integer offsets, and
$$
 |h|+|k|\le(1-\epsilon)\frac{\log p}{\log\log p}.
$$
For sufficiently large $p$, the possibilities are:
- $H=0$, and $|c_1c_2|=1$;
- $H=-1$, and either $h=-1,k=0,f=1/b$ or $h=0,k=-1,f=1-1/b$; in both situations $|c_1c_2|=b$;
- $H=-2$, only $f=1/2,\ h=k=-1,\ |c_1c_2|=4$. Here $\alpha=1/2$ and the rows coincide.

Indeed the correction to the complementary product $m!m'!$ modulo $p$ is $(-1)^k U_f(h)/U_f(-k)$, where $U_f(v)=\prod_{i=1}^{v}(i-f)$ for $v\ge0$ and reciprocal backward products are used for $v<0$. Clearing denominators in the product congruence gives rational equality, because its numerator differences have size at most $p^{1-\epsilon+o(1)}$. If $H>0$ the ratio is a product of $H$ consecutive factors with denominator $b$ and numerators coprime to $b$, so it is not an integer. For $H<0$ the reciprocal product can be an integer only when every consecutive numerator is $1$ or $-1$. Two consecutive numerators differ by $b$; this leaves exactly the listed possibilities. The length-two case forces the original denominator to be 2, because $p$ is coprime to the denominator of $\alpha$.

For the square-digit compatibility, given one actual square contact, set $r=p-1-n$ and regard $V_H(Z)=(r+H)!/r!$ as the finite product or reciprocal product with $r=(1-\alpha)Z+f-1-h$. Wilson reflection gives
$$
 n!r!\equiv(-1)^{n+1}\big[1-p(W_p-H_n)\big]\pmod {p^2}.
$$
After the first-digit product match, the second row is an actual square contact exactly when
$$
 W_p-H_n\equiv V_H'(0)/V_H(0)\pmod p .
$$
The right side is 0 for $H=0$, and $-(1-\alpha)/(f-1-h)$ for $H=-1$. This is compatibility given one square contact, not existence of either.
