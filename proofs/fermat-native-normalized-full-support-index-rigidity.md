# Actual native residual-index profiles cannot have a large common scale with small normalized coefficients

*AI-assisted unconditional partial result, 27 December 2026. No priority claim.* The earlier [rational residual-index graph sieve](fermat-rational-prime-rank-graph-sieve.md) concerns prescribed graphs for an individual owner as a function of the rank; [cyclotomic Newton screens](fermat-cyclotomic-newton-owner-screens.md) concern prescribed cofactor relations. Here the common scale is arbitrary and may be exponential in the rank, but the hypotheses and conclusions concern the **entire actual native support**. In the seed-five color a direct polynomial identity yields an exponential lower bound on the normalized coefficients. No bound on a generic isolated square owner is asserted without this profile restriction.

## 1. All fixed dyadic colors: a polynomial bound on the rank

Fix $s\ge0$, $P=2^s$, $C=2P$, $F=2^P+1$. Let $r$ be an odd prime not dividing $F$. The exact factorization of the actual row is
$$
2^{Pr}+1=F\prod_{i=1}^t p_i^{e_i},
\qquad p_i=1+Cr k_i,\quad k_i\ge1,
$$
where the $p_i$ are all distinct native primes, and $e_i\ge1$ are their actual multiplicities. Indeed if $\ell\mid 2^{Pr}+1$, then its order has 2-primary part $2P$ and odd part dividing $r$, so is either $2P$ or $2Pr$. In the first case $\ell\mid F$, and its valuation is unchanged by LTE because $r\nmid F$. In the second case it is a native prime of order $Cr$. Assume at least one true native square owner $e_i\ge2$, and put
$$
g=\gcd(k_1,\ldots,k_t),\qquad
a_i=k_i/g,\qquad X=Crg,\qquad d=\sum_i e_i,\qquad
W=\prod_i a_i^{e_i},\qquad M=\max_i a_i .
$$
Thus the $a_i$ are distinct positive integers, and there is no upper bound on $g$. In particular all factor heights are unrestricted except by their actual row.

For each fixed total multiplicity $d$, there is an effectively computable constant depending only on $P,d$ such that
$$
r\ll_{P,d} W^{3d}, \qquad M\gg_{P,d} r^{1/(3d^2)}.
$$

**Proof.** Form the integer polynomial
$$
f(Y)=F\prod_i(1+a_iY)^{e_i}-1 .
$$
It has degree exactly $d$, positive leading coefficient $FW$, and $f(X)=2^{Pr}$. If $e_i\ge2$, then $f'(-1/a_i)=0$ and $f(-1/a_i)=-1$. Thus $f$ cannot have only one distinct complex root, since every derivative root of a single-root polynomial of degree at least two must be that same root. Apply A. Bérczes, B. Brindza and L. Hajdu, [*On the power values of polynomials*](https://publi.math.unideb.hu/paper/482/download/10_5486_PMD_1998_1993.pdf), Publ. Math. Debrecen 53 (1998), 375–381, Theorem on p. 375. For an integer polynomial of degree $d$ with at least two distinct zeros, a solution $f(x)=b y^z$ with integers $|y|>1,z>1,b\ne0$ satisfies
$$
z<c_d\mathcal M(f)^{3d}\log^3|2b|,
$$
where $c_d$ is effective depending only on $d$ and $\mathcal M(f)$ is the ordinary multiplicative Mahler measure, not its logarithm. Here $b=1,y=2,z=Pr$. Since Mahler measure is bounded by coefficient $\ell^1$-norm,
$$
\mathcal M(f)\le F\prod_i(1+a_i)^{e_i}+1
\le(F+1)2^d W .
$$
Insert this and $W\le M^d$ to prove the bounds. In particular for any bounded $d$ and fixed normalized profile $(a_i,e_i)$, no arbitrarily large rank can occur even if the common factor $g$ varies without restriction. More generally uniform $M=o(r^{1/(3d^2)})$ for fixed $d,P$ is excluded eventually. This is an actual square-owner consequence of a full factorization profile, not an assertion that a general support is small.

## 2. Seed-five color: the elementary Aurifeuillian eliminant

Now take $P=2,C=4,F=5$, so $r>5$ is any odd prime. Put $x=2^r,u=2^{(r+1)/2}$, and use the exact coprime rational limbs
$$
A_\pm=x+1\pm u,\qquad A_+A_-=2^{2r}+1,\qquad u^2=2x.
$$
Exactly one limb contains seed prime 5, with valuation one. Relabel the seed limb by S and the other by T, and let $\mathcal I_S,\mathcal I_T$ be the disjoint sets of indices of the actual native primes dividing them. In the preceding definitions of $g,a_i,X,d,W,M$, no repeated native prime is now required. Define integer polynomials
$$
U(Y)=5\prod_{i\in\mathcal I_S}(1+a_iY)^{e_i},\qquad
V(Y)=\prod_{i\in\mathcal I_T}(1+a_iY)^{e_i}.
$$
Then $U(X)=A_S,V(X)=A_T$, including full actual depths. The exact arithmetic identity
$$
(A_+-A_-)^2=4(A_++A_--2)
$$
follows from $u^2=2x$. Therefore the polynomial
$$
H(Y)=(U(Y)-V(Y))^2-4(U(Y)+V(Y)-2)
$$
vanishes at the nonzero integer $X=4rg$, and at zero because $U(0)=5,V(0)=1$. But $H\not\equiv0$: if it were identically zero, writing $Z=(U-V)/2$ gives $U=((Z+1)^2+1)/2,\ V=((Z-1)^2+1)/2$. Both would be strictly positive at every real argument. At least one U,V is nonconstant and a product of real linear factors, so has a real zero, contradiction. In fact previous actual kernel results show both contain native odd-depth primes; this stronger fact is not needed.

The polynomial integer coefficient norm gives immediately
$$
\|U\|_1+\|V\|_1
=5\prod_{\mathcal I_S}(1+a_i)^{e_i}+\prod_{\mathcal I_T}(1+a_i)^{e_i}
\le6\,2^d W .
$$
Consequently $\|H\|_1\le36\,4^dW^2+24\,2^dW+8\le68\,4^dW^2$, using $2^dW\ge1$. As H is nonzero and its leading coefficient is a nonzero integer, any real root of size at least one is bounded by its norm: for $H(Y)=\sum_{j=0}^{D_H}c_jY^j$, $X^{D_H}\le |c_{D_H}| X^{D_H}\le\sum_{j<D_H}|c_j|X^{D_H-1}$. Thus
$$
X\le68\,4^dW^2 .
$$
At the actual row, $A_+A_-\le5(2X)^dW$, so we obtain the uniform inequalities
$$
\boxed{\ (2d+1)\log W\ge
 2r\log2-\log5-d\log136-d^2\log4 \ },
$$
$$
\boxed{\ \log M\ge
 \frac{2r\log2-\log5-d\log136-d^2\log4}{d(2d+1)}\ } .
$$
When $d$ is bounded these force the largest normalized residual coefficient to grow exponentially in $r$; more generally they force $\log M\gg r/d^2$ as long as $d^2=o(r)$. No height condition whatsoever is imposed on $g,X$, or the actual owner primes. Equivalently their **common scale** is bounded by the normalized product via $4rg\le68\,4^dW^2$. For any particular true square owner $p_i$, $a_i^2\le W$, so also $p_i=1+a_iX\le136\,4^dW^{5/2}$. This is a height-sensitive restriction even outside an asymptotic rank range.

An additional elementary exact congruence on the common scale is available. Let $\sigma\in\{+1,-1\}$ indicate which original limb contains 5. Since $A_\sigma\equiv5,\ A_{-\sigma}\equiv1\pmod X$, their difference $2\sigma u$ is $4\bmod X$. Dividing by 4 gives
$$
rg\mid 2^{(r-1)/2}-\sigma,\qquad \sigma=(2/r).
$$
The latter equality follows by reduction modulo r and Euler's criterion. This congruence uses the actual complementary limb partition, not just total product residue.

## 3. First nonvanishing coefficient and an exact hierarchy

Write $\kappa=\operatorname{ord}_{Y=0}H$, a finite integer between 1 and $2d$. Since $H(X)=0$ and $X\in\mathbf Z_{>0}$, dividing $H$ by $Y^\kappa$ shows
$$
X\mid [Y^\kappa]H .
$$
In particular the coefficient on the right is nonzero. Define the weighted moments
$$
s_j=\sum_{\mathcal I_S}e_i a_i^j,\qquad t_j=\sum_{\mathcal I_T}e_i a_i^j .
$$
We have $H'(0)=4(5s_1-3t_1)$. If $5s_1\ne3t_1$, then
$$
rg\mid5s_1-3t_1,\qquad X\le20dM,
$$
and hence
$$
\log M\ge r\log2/d-\tfrac12\log(40d)-\log5/(2d).
$$
If equality $5s_1=3t_1$ holds, write $s_1=3h,t_1=5h$ with $h\in\mathbf Z_{>0}$. The next coefficient is
$$
[Y^2]H=2(20h^2-5s_2+3t_2).
$$
If this does not vanish then $X$ divides this exact nonzero integer; if it vanishes there is the further necessary identity $5s_2-3t_2=20h^2$. These formulas follow by differentiating the two products at zero, where $U'(0)=5s_1,V'(0)=t_1,U''(0)=5(s_1^2-s_2),V''(0)=t_1^2-t_2$. Higher coefficients give the same exact integer divisibility for the first nonzero one, not an approximation or only parity condition.

For any $\kappa$, the six terms $U^2,V^2,-2UV,-4U,-4V,8$ show
$$
|[Y^\kappa]H|\le68\binom{2d}{\kappa}M^\kappa.
$$
Indeed each product with nonnegative coefficients has at most $2d$ linear factors counting multiplicities, each coefficient bounded by $M$, and the sum of absolute constant multipliers of the six terms is 68. Combining $X\le|[Y^\kappa]H|$ with $A_+A_-\le5(2MX)^d$ gives the sharper conditioned bound
$$
\boxed{\ \log M\ge
 \frac{2r\log2-\log5-d\log136-d\log\binom{2d}{\kappa}}
 {d(\kappa+1)}\ }.
$$
Thus generic first-moment imbalance gives a much larger normalized-height floor than the unrestricted coefficient estimate. The exception is an exact integer moment identity, not an unquantified near balance.

The order $\kappa$ can further be bounded in terms of the number $t$ of distinct native primes, independently of any high depth:
$$
\kappa\le \min\{2\max(\deg U,\deg V),\ 5+15(t-1)\}.
$$
To prove the second bound, select a $\mathbf C$-linearly independent subset $f_1,\ldots,f_b$, $b\le6$, of the polynomials $U^2,V^2,UV,U,V,1$ spanning their space. Since $H\ne0$ lies in this space, one basis element can be replaced by H while maintaining independence. Put $Q(Y)=\prod_{i=1}^t(1+a_iY)$, of degree $t$ because the $a_i$ are distinct. Each $f_j'/f_j=P_{j,1}/Q$ has $\deg P_{j,1}\le t-1$. Inductively $f_j^{(h)}/f_j=P_{j,h}/Q^h$ with $\deg P_{j,h}\le h(t-1)$, using the recurrence $P_{j,h+1}=P_{j,1}P_{j,h}+QP_{j,h}'-hQ'P_{j,h}$. The Wronskian of the $b$ independent polynomials is nonzero (characteristic zero). Factoring $f_j$ from each column and $Q^{-h}$ from row $h=0,\ldots,b-1$ expresses it as a product of factors nonzero at zero times a nonzero polynomial determinant of degree at most $b(b-1)(t-1)/2$. Its zero order at zero is at most that degree. Replacing one column by H multiplies the determinant by a nonzero constant, while its entries in that column have zero orders at least $\max(0,\kappa-h)$. Thus $\kappa-b+1\le b(b-1)(t-1)/2$, proving the stated bound. The degree bound is immediate from the definition of H.

These elementary restrictions use the original actual split and all the prime multiplicities. They rule out a much larger common scale than the normalized residual coefficients can sustain, and show that a square owner at large index cannot be accompanied exclusively by a bounded-complexity proportional full support. They still permit arbitrary large $a_i$ and arbitrary non-proportional supports. In particular no assertion that the unrestricted squarefree-infinitude problem for $2^n+1$ is solved follows.

## Appendix: single owning limb, with the other limb unrestricted

The bounds above use a common scale across the entire actual row. One can also obtain restrictions from just one limb, with the **opposite limb and all its factors unrestricted**. As before let $r>5$ be an odd prime, write $j=(r-1)/2$ and $a=2^j$, and let the seed sign $\sigma=(2/r)$. Then
$$
A_S=2a^2+2\sigma a+1,\qquad A_T=2a^2-2\sigma a+1
$$
are the seed-five and seed-free limbs respectively.

Fix either owning limb, with seed contribution $b_0=5$ or 1, and put
$$
g=\gcd_{i\ {\rm in\ owning\ limb}}k_i,\qquad
X=4rg,\qquad A_i=k_i/g,\qquad
d=\sum_{i\ {\rm in\ limb}} e_i,\qquad M=\max_i A_i .
$$
Here the gcd and the normalized coefficients concern this limb only. Set $U(Y)=b_0\prod_i(1+A_i Y)^{e_i}$. Assume the owning limb contains a true square owner.

### A. Finiteness for every fixed single-limb normalized profile

For a fixed profile $b_0,(A_i,e_i)$, only finitely many $r$ can occur, without any restriction on the common scale $g$ or the opposite limb. Indeed put $Y=2a$, and let $\tau=\sigma$ in the seed limb and $\tau=-\sigma$ in the seed-free limb. The actual relation is
$$
(Y+\tau)^2+1=2U(X),\qquad Y=2^{j+1}.
$$
For each of the two choices of $\tau$, consider this plane curve with $Y$ inverted (adjoin a coordinate $Z$ satisfying $YZ=1$). It is geometrically irreducible: $2U(X)-1$ cannot be a square in $\mathbf C(X)$. A polynomial which is a square in $\mathbf C(X)$ is a square polynomial in $\mathbf C[X]$; here its leading coefficient is positive real and all coefficients are real, so choosing positive leading square root makes the square root polynomial real by conjugation. But at any real root of the nonconstant product $U$, the polynomial $2U-1$ equals $-1$, a contradiction.

The omitted divisor in its smooth projective normalization has at least three distinct geometric points. At $Y=0$ the $X$-coordinates satisfy $U(X)=1$, and $U(X)-1$ has at least two distinct roots: at a repeated-factor root of U (provided by the actual square owner), $(U-1)'=0$ while $U-1=-1$, precluding a one-root polynomial. Each of the distinct affine $Y=0$ points has at least one place of the normalization above it, giving two distinct omitted places; a pole of the nonconstant function X is another distinct omitted place. Therefore Siegel's S-integral-point theorem (for example as stated in [Corvaja–Zannier, *On integral points on surfaces*, Annals of Math. 160 (2004), p. 705](https://annals.math.princeton.edu/2004/160-2/p09)) gives only finitely many points with $X,Y,1/Y\in\mathbf Z[1/2]$. The original points meet this condition. Singular points are finite, and normalization of the affine curve does not change the finiteness conclusion. This proves the claimed single-limb profile finiteness; no explicit bound is claimed from Siegel. In this argument all profiles are fixed, unlike the quantitative estimates below.

### B. A quantitative elementary bound for the seed-free owning limb

Suppose $b_0=1$, and $d\ge3$. Put $S_1=\sum_i e_i A_i\le dM$, write $U(X)-1=X L(X)$ with integer polynomial $L$ satisfying $L(0)=S_1$. The actual relation is
$$
X L(X)=2a(a-\sigma).
$$
Since $a=2^j$ and $a-\sigma$ is odd, the right side has 2-adic valuation $j+1$. Let $b=v_2(X)\ge2$.

If $b>v_2(S_1)$, then $L(X)\equiv S_1\pmod X$ gives exactly $b=j+1-v_2(S_1)$. From $X\ge2^b,\ U(X)\ge X^d$ and $U(X)=A_T\le4a^2=2^{2j+2}$, we obtain
$$
M\ge 2^{(1-2/d)(j+1)}/d .
$$

Otherwise $2^b\le S_1\le dM$. Put $G=X/2^b$, which is odd, and $h=(a-\sigma)/G\in\mathbf Z_{>0}$, since $G\mid a-\sigma$. The relation becomes
$$
2^{b-1}L(X)=ah .
$$
Reduce modulo G, using $a\equiv\sigma$ and $L(X)\equiv S_1$, to obtain
$$
h\equiv\sigma\,2^{b-1}S_1\pmod G.
$$
If $h\ne\sigma\,2^{b-1}S_1$, then $G\le h+2^{b-1}S_1$, hence $G^2\le a+1+2^{b-1}S_1G$, and $G\le\sqrt{a+1}+(dM)^2/2$. Indeed the positive root of $G^2-BG-C\le0$ is at most $B+\sqrt C$. Multiplying by $2^b$ gives
$$
X\le dM\sqrt{a+1}+\tfrac12d^3M^3.
$$
If equality $h=\sigma 2^{b-1}S_1$ holds instead, positivity forces $\sigma=1$, and $a=1+XS_1/2$. Substituting into $U(X)=1+2a(a-1)$ gives $U(X)=1+XS_1+X^2 S_1^2/2$. Write $U(Y)=\sum_{j'=0}^d c_{j'}Y^{j'}$. Its second coefficient satisfies $c_2=(S_1^2-\sum_i e_i A_i^2)/2$. So
$$
\sum_{j'\ge3}c_{j'}X^{j'-2}=\tfrac12\sum_i e_i A_i^2.
$$
Since $d\ge3$, $c_3\ge1$, giving $X\le dM^2/2$, which is also within the preceding upper bound. This proves an exact dichotomy: either the displayed first-case exponential lower bound for M holds, or $X\le dM\sqrt{a+1}+d^3M^3/2$.

In particular take $d=3$, the case of a genuine isolated depth-two owner $p^2$ and exactly one other ordinary native prime $q$ in the owning seed-free limb. There may be any number of primes of any depth in the opposite limb. In the first case the floor $M\ge2^{(j+1)/3}/3$ suffices. In the second case $a^2\le A_T\le(2MX)^3$ and hence
$$
a^{2/3}\le6 M^2\sqrt{a+1}+27M^4.
$$
For all $a\ge1$, if $M<c a^{1/12}$, the right hand side is at most $(6\sqrt2 c^2+27c^4)a^{2/3}$. Taking for instance $c=1/10$ makes the coefficient less than 1. Thus in this minimal singleton case
$$
\boxed{\ M\ge \tfrac1{10}a^{1/12}=\tfrac1{10}2^{(r-1)/24}\ }.
$$
This is unconditional, effective, and concerns only the two normalized residual indices in the owning limb. In particular their maximum cannot be subexponential in r; the common scale of two arbitrarily high owner primes cannot conceal a fixed-proportional pair. It does not exclude a pair with very large normalized ratios.

### C. A weaker quantitative bound for both owning limbs in the minimal singleton case

For $d=3$ as above, write $U(Y)=b_0(1+A Y)^2(1+B Y)$, where $A$ labels the unique depth-two native prime and $B$ the ordinary companion; $A,B$ are positive coprime distinct integers. Then $f(Y)=2U(Y)-1$ is a squarefree cubic for every such profile. Its only possible common root with its derivative would be the non-U-root critical point $Y_c=-(2A+B)/(3AB)$. Indeed $U'$ has one root at $-1/A$ (where $f=-1$) and one at $Y_c$. At $Y_c$ a repeated root would require
$$
8b_0(A-B)^3=27AB^2 .
$$
Hence $A>B$, and coprimality implies $AB^2\mid8b_0$. For $b_0=1$ the possible pairs (A,B) are $(2,1),(4,1),(8,1)$; for $b_0=5$ they are $(2,1),(4,1),(5,1),(8,1),(10,1),(20,1),(40,1),(5,2)$. This enumeration follows simply from $B^2\mid8b_0$ and $A\mid8b_0/B^2$, with $A>B$ and gcd 1. None satisfies the equality, by direct integer substitution. Thus $f$ is squarefree, exactly the hypothesis of the hyperelliptic height bound.

Apply A. Bérczes, J.-H. Evertse and K. Győry, [*Effective results for hyper- and superelliptic equations over number fields*](https://publi.math.unideb.hu/paper/1797/download/10_5486_PMD_2013_5748.pdf), Publ. Math. Debrecen 82 (2013), 727–756, Theorem 2.2, Eq. (2.6), journal p. 730. In K=Q with the infinite place only, for a squarefree cubic $f\in\mathbf Z[Y]$, its bound for $f(X)=T^2$ is
$$
\max(h(X),h(T))\le12^{212\cdot3^4}\exp(50\cdot3^4\widehat h),
$$
where $\widehat h$ is the logarithm of the maximum of 1 and the absolute coefficient heights of f (the right-hand coefficient $b=1$ here). Since $T=2a+\tau$ and $\exp\widehat h\le\|f\|_1\le(16b_0+1)M^3$, it follows that
$$
r\ll M^{12150},\qquad M\gg r^{1/12150}
$$
with absolute effective constants. This is much weaker than the exponential seed-free result, but it holds also in the seed limb, without any information on factors of the opposite limb and for moving normalized coefficients. The proof uses the exact singleton depth-two and one ordinary native companion profile; more complicated actual supports are not covered quantitatively by this last cubic argument.

### D. Seed-limb predecessor-branch split

There is a further elementary restriction specific to the seed-containing owning limb. It is independent of the factors of the opposite limb. Retain the single-limb definitions above, with $b_0=5$ and $d\ge3$. Put $G=rg$, $X=4G$, $S_1=\sum e_iA_i$, $S_2=\sum e_iA_i^2$, and $L(Y)=(U(Y)/5-1)/Y$ so that $L(0)=S_1$. We obtain
$$
5X L(X)=A_S-5=2(a-\sigma)(a+2\sigma).
$$
The last integer has exact 2-adic valuation 2 since $j\ge3$, so $G$ is odd. Define
$$
G_1=\gcd(G,a-\sigma),\qquad G_2=G/G_1.
$$
Then $G_2\mid(a+2\sigma)/2=a/2+\sigma$, and $\gcd(G_1,G_2)\mid3$, because the gcd of the two odd predecessor factors divides 3. These assertions hold with their full powers: taking the gcd allocates up to the available valuations at the first factor, and the remaining valuations come from the second. In particular r divides $G_1$. Write
$$
h_1=(a-\sigma)/G_1,\qquad h_2=(a+2\sigma)/(2G_2).
$$
Both are positive integers, and the exact identities are
$$
h_1h_2=5L(X),\qquad 2G_2 h_2-G_1 h_1=3\sigma.
$$
Multiplying the second identity by $h_1$ and reducing modulo $G_1$, then multiplying it by $h_2$ and reducing modulo $G_2$, gives respectively
$$
3\sigma h_1\equiv 10G_2 S_1\pmod{G_1},\qquad
3\sigma h_2\equiv -5G_1 S_1\pmod{G_2}.
$$
No coprimality cancellation is used in these congruences.

If either difference vanishes as an integer rather than merely modulo the indicated divisor, its sign fixes $\sigma$: in the first case $\sigma=+1$ and $a=1+(5/6)X S_1$; in the second case $\sigma=-1$ and $a=2+(5/6)X S_1$. Both substitutions yield $U(X)=5+5 X S_1+(25/18)X^2S_1^2$. In $U(Y)/5$ the coefficient of $Y^2$ is $(S_1^2-S_2)/2$, while all higher coefficients are nonnegative and the cubic coefficient is at least one because $d\ge3$. Subtracting the quadratic terms and dividing by $X^2$ gives
$$
X\le \tfrac12 S_2-\tfrac29 S_1^2\le d M^2/2 .
$$

Otherwise the nonzero congruence differences give
$$
G_1\le10G_2S_1+3h_1,\qquad G_2\le5G_1S_1+3h_2.
$$
Multiplying the first by $G_2$, substituting $h_1=(a-\sigma)/G_1$, and solving the resulting quadratic inequality for $G$ gives $G\le10S_1 G_2^2+\sqrt{3(a+1)}G_2$. Similarly the second gives $G\le5S_1G_1^2+\sqrt{3(a+2)/2}G_1$. Thus with $m_0=\min(G_1,G_2)$,
$$
G\le10S_1 m_0^2+\sqrt{3(a+2)}m_0 .
$$
In summary either $X\le dM^2/2$ or the displayed branch-split upper bound holds. In the minimal isolated depth-two profile $d=3$ this gives the explicit necessary inequality
$$
\boxed{\ M\min(G_1,G_2)\ \ge\ \tfrac1{100}a^{1/6}
 =\tfrac1{100}2^{(r-1)/12}\ }.
$$
Indeed $A_S\ge a^2$, $A_S\le5(2MX)^3$, so $X\ge a^{2/3}/(4M)$ and $G\ge a^{2/3}/(16M)$. In the first case $X\le3M^2/2$ forces $M^3\ge a^{2/3}/6$, which already implies the asserted inequality since $m_0\ge1$. In the second case $S_1\le3M$ and $a\ge8$ give $G\le30Mm_0^2+2\sqrt a\,m_0$. If $m_0<c a^{1/6}/M$, its right side is at most $(30c^2+2c)a^{2/3}/M$, less than $a^{2/3}/(16M)$ for $c=1/100$.

For example, if either predecessor component of the common scale is 1, the normalized coefficient $M$ must be exponential in r. More generally if $M=\exp(o(r))$, each of the two **different predecessor odd integers** $a-\sigma$ and $a/2+\sigma$ must have an actual divisor of size between $a^{1/6-o(1)}$ and $a^{1/2+o(1)}$. The lower bound is the preceding inequality; the upper follows from $G_1G_2=G\le O(a^{2/3})$, since $U(X)\ge5X^3$ and $A_S\le4a^2$. Thus a small normalized profile in the seed limb requires genuine large common-index contributions from both branches, not only one. This is an unconditional restriction, not a proof that both branches cannot have such divisors.

## Appendix: factor gaps by restricted-denominator approximation

This restriction uses the actual prime factors with no assumption about common residual indices, and concerns both owning limbs. It uses the unconditional, generally ineffective theorem of D. Ridout, [*Rational approximations to algebraic numbers*, Mathematika 4 (1957), 125–131](https://doi.org/10.1112/S0025579300001182), specifically its restricted-denominator consequence: for a fixed real algebraic irrational $\alpha$, fixed finite prime set S and fixed $\eta>0$, only finitely many reduced fractions $m/n$ with n positive supported on S satisfy $|\alpha-m/n|<n^{-1-\eta}$. See also Bugeaud, *Quantitative versions of the subspace theorem and applications*, the stated Ridout theorem and its fixed-base corollary (2.2).

**Actual cluster theorem.** Fix total native depth $d\ge3$ and $\varepsilon>0$. In either Aurifeuillian limb at a sufficiently large prime rank r, if its entire actual native support with multiplicities has total depth d, its prime diameter must exceed $p^{1/2-\varepsilon}$, where p is its smallest native prime. There is no restriction on the factorization of the opposite limb, on the size of the native primes, or on their residual indices. Likewise for every fixed dyadic color the entire native support of a prime-rank row of fixed total depth $d\ge2$ satisfies the same conclusion.

To prove the first statement, let the primes be $p_i=p+h_i$ with integer $0\le h_i\le H$, weighted by actual multiplicities $e_i$, summing to d. Divide the limb by its seed factor $b\in\{1,5\}$. Suppose $H\le p^{1/2-\varepsilon}$ on an unbounded sequence of such prime ranks. It suffices to take $0<\varepsilon<1/2$; any larger threshold exponent follows by weakening the epsilon. Then all factors are asymptotic to p, and the row identity gives $p\asymp 2^{r/d}$. Put $m=p+\sum e_i h_i/d$, the rational weighted arithmetic mean. Expanding the product of the d factors counted with multiplicity and the dth power of their mean, their constant and linear terms in the $h_i$ agree, and all terms of degree at least two have size $O_d(p^{d-2}H^2)$ since $H=o(p)$. Taking dth roots, by the mean value theorem on the comparable positive scales,
$$
\left|m-\left(\prod_i p_i^{e_i}\right)^{1/d}\right|\ll_d H^2/p .
$$
The actual limb is $b\prod p_i^{e_i}=2^r+1\pm 2^{(r+1)/2}$. The difference of its normalized dth root from $(2^r/b)^{1/d}$ is $O_d(p^{1-d/2})$. It follows that
$$
|m-(2^r/b)^{1/d}|\ll_d p^{-\delta},\qquad
\delta=\min(2\varepsilon,d/2-1)>0 .
$$
Write $r=dt+j$, with $0<j<d$ for prime $r>d$. Pass to a fixed j and b if infinitely many ranks exist. Then $m/2^t$ is a rational with denominator dividing $d2^t$ and
$$
\left|\frac m{2^t}-(2^j/b)^{1/d}\right|\ll 2^{-(1+\delta)t}.
$$
The fixed target is irrational: if b=1 the exponent j is strictly between 0 and d, and if b=5 its 5-adic valuation before taking the dth root is −1. Reducing the fraction gives denominator supported on primes dividing $2d$, of size at most $d2^t$; the displayed bound is less than denominator raised to $-1-\delta/2$ for all sufficiently large t. Ridout gives finitely many reduced approximants, incompatible with their errors tending to zero to the irrational target. This proves the first assertion, including a hypothetical single native factor (diameter zero), though the preceding no-proper-power theorems are stronger in that particular case.

For the whole native support in fixed color $P=2^s$, use the exact identity $F\prod p_i^{e_i}=2^{Pr}+1$ for $r\nmid F=2^P+1$, as in Section 1. The same weighted-mean estimate applies; the root disturbance from the final $+1$ is $O(p^{1-d})$ rather than $O(p^{1-d/2})$. Write $Pr=dt+j$, now allowing zero residue, and use the fixed target $(2^j/F)^{1/d}$. It is irrational because F is never a proper integral power: for an odd prime exponent $\ell$, an equality $F=B^\ell$ would factor $2^P=(B-1)(1+B+\cdots+B^{\ell-1})$ with the second factor odd and greater than one; for an even exponent, $F=B^2$ leads to odd B and the powers of two $B-1,B+1$ differing by two, possible only $B=3,P=3$, not dyadic. Thus some odd prime valuation in F is not divisible by d. Ridout applies exactly as above.

**Fixed rational-ratio gap for the minimal singleton.** If an actual owning limb has exactly one depth-two native prime p and one ordinary native companion q, then for any fixed positive rational $c=u/v$ and every $\varepsilon>0$, eventually
$$
|q-cp|>p^{1/4-\varepsilon}.
$$
In the original unscaled case $c=1$, the cluster theorem strengthens this to $p^{1/2-\varepsilon}$. More generally if the rational $2^j v/(bu)$ is not a rational cube in the fixed residue class $r\equiv j\pmod3$ and seed contribution $b\in\{1,5\}$, the same stronger $1/2$ exponent holds for that ratio.

Indeed suppose $|h|=|q-cp|\le p^{1/2-\varepsilon}$, put $w=(v/u)h$, $m=p+w/3$. Then $m=(2u p+v q)/(3u)$, and
$$
m^3-(v/u)p^2q=(w^2/3)p+w^3/27\ge0
$$
for large p, since $w=o(p)$. The same cube-root estimate gives $|m-(2^r v/(bu))^{1/3}|\ll p^{-\delta}$ for some $\delta>0$, with constants allowed to depend on c and epsilon. For fixed $r=3t+j,\ j\in\{1,2\}$, the reduced rational $m/2^t$ has denominator supported on primes of $6u$. The irrational-target case follows from Ridout. If the target $\alpha=(2^jv/(bu))^{1/3}$ is rational, however, the difference $m-\alpha2^t$ belongs to a fixed rational lattice (denominators dividing a fixed integer independent of t), and tends to zero. Therefore it is identically zero for all sufficiently large t in any such sequence. The cube identity then says
$$
(w^2/3)p+w^3/27=-(v/(bu))(1\pm2^{(r+1)/2}).
$$
The plus limb is impossible since the right side is negative. In the minus limb it is positive and comparable to $2^{r/2}\asymp p^{3/2}$, whereas the left side is $O_c(ph^2)$. This forces $|h|\gg_c p^{1/4}$, excluding the claimed $p^{1/4-\varepsilon}$ neighborhood for either limb and every fixed residue class. All conclusions are unconditional but do not bound arbitrary non-clustered factors or prove fixed-shift squarefree infinitude.
