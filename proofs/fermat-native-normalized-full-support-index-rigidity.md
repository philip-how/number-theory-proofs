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
