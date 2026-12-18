# Effective common-divisor bounds in arbitrary fixed rank

*AI-assisted proof note. The quantitative input is the independently checked Effective Subspace Theorem stated below. These are common-divisor and modular-order bounds, not a proof that a fixed shifted sequence has infinitely many squarefree terms.*

Let \(u_1,\ldots,u_r\) be multiplicatively independent positive rationals, where \(r\ge2\) is fixed, and write \(u_i=a_i/b_i\) in lowest terms. Let \(B\) be the sum of logarithms of the distinct primes in their numerator and denominator support. Put
\[
 n_i=1+h(u_i),\qquad N=\max_i n_i,\qquad P=\prod_i n_i,\qquad
 \rho=\frac{N}{1+B},\qquad G=\gcd_i|a_i-b_i|.
\]
Here \(h\) is the absolute logarithmic height. When \(\rho\) is sufficiently large, effectively in \(r\),
\[
       \log G\ll_r P^{1/r}
                 \left(\frac{\log_3\rho}{\log_2\rho}\right)^{(r-1)/r}.
       \tag{1}
\]
The logarithms can be truncated at fixed lower cutoffs. In particular \(\rho\asymp N\) for fixed prime support. The dependence on \(N/(1+B)\) rather than \(N\) is useful for input prime support approaching the full logarithmic height.

For fixed multiplicatively independent positive rational generators \(g_1,\ldots,g_r\), this implies the effective modular-order bound
\[
  |\langle g_1,\ldots,g_r\bmod Q\rangle|
   \gg_{g_1,\ldots,g_r}(\log Q)^r
               \left(\frac{\log_3 Q}{\log_4 Q}\right)^{r-1}
       \tag{2}
\]
for all sufficiently large \(Q\) coprime to the support. This is a quantitative version of the qualitative growth beyond the logarithmic rank scale. The classical two-variable greatest-common-divisor bounds are due to [Bugeaud, Corvaja and Zannier](https://www.rnta.eu/9MSRNTA/Corvaja.pdf), and the qualitative modular-order formulation for two primes appears in [Varjú](https://arxiv.org/abs/2104.04367). The argument below uses the recent effective theorem, with a dimension-reducing argument instead of an ineffective exceptional-set conclusion.

## A short relation forces a small ratio

We use [the independently verified Alpöge–Anonymous–Claude Effective Subspace Theorem](https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/index.html), with [the exact checked statement here](https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/logs/EffectiveSubspace.lean). Over \(\mathbb Q\), with dimension \(d\), \(l\) available forms of list height zero and the exponent \(d+1\), its height threshold is
\(\exp(\exp(O(d\log(d+l+2))))(1+\sum_{p\in S}\log p)\). Above the threshold it supplies a nonzero rational linear relation of logarithmic projective height at most \(4^d(d+1)^2\). Only this specialization is needed.

Suppose
\[
                            \sum_{i=1}^{m} b_iU_i=0
\]
with every term nonzero, rational \(U_i\) of joint prime-support log mass at most \(B_0\), and \(h(b_i)\le T\). Then some pair has
\[
                     h(U_i/U_j)\le D_m(1+B_0+T),
             \qquad D_m=\exp(\exp(O(m\log(m+2)))).
             \tag{3}
\]
Indeed take \(x=(b_1U_1,\ldots,b_{m-1}U_{m-1})\). Select the real place and the primes dividing any numerator or denominator of a term, including the omitted one. At each place replace one largest coordinate form by the sum of the coordinate forms; every frame is independent and all forms have list height zero. The normalized product is **exactly** \(H(x)^{-m}\): at each place the replacement changes the product of coordinate norms by \(|b_mU_m|_v/\max_i|x_i|_v\), and the products of the norms of all individual terms over the selected places are one. Outside the selected places \(x\) consists of units, so its local max norm is one there.

For \(m\ge3\), if the height threshold holds, the checked theorem yields a relation among at most \(m-1\) of the original \(U_i\); normalize the output coefficients to primitive integers and multiply them by the respective \(b_i\). Their log heights increase by at most \(4^{m-1}m^2\). Discard zero coefficients and repeat. At every stage the added coefficient support costs at most twice the sum of coefficient log heights. If instead the threshold fails, any two coordinates of the current \(x\) have ratio height at most \(\log H(x)\); returning to \(U_i/U_j\) costs at most twice the current coefficient-height bound. With two terms their ratio is the quotient of the coefficients. This proves (3), including its stated dependence on \(m\).

For a nondegenerate relation (no zero proper subsum), (3) also bounds the height of **every** pair ratio with the same double-exponential shape of \(D_m\). Repeatedly merge a close pair into one term, with coefficient \(b_i+b_j(U_j/U_i)\) at representative \(U_i\). The coefficient is nonzero and the shortened relation is nondegenerate, since any proper subsum would lift to a proper subsum of the original. Its coefficient height is at most \(2T+h(U_j/U_i)+\log2\); recompute the support bound on the coefficient part after each merge. The at most \(m-1\) merge edges, including the last two-term relation, connect all the original monomials, and yield the claim by the triangle inequality for heights. This additional consequence is not needed below.

## The adaptive grid

Write \(g=\log G\) and sort \(n_1\le\cdots\le n_r\). We have \(g\le n_1\). Suppose \(g\) exceeds a sufficiently large constant in (1). For \(k\) initially equal to \(r\), put
\[
                    \lambda_k=\left(\frac{\prod_{i\le k}n_i}{g}\right)^{1/(k-1)}.
\]
If \(n_k>\lambda_k\), drop that largest scale and continue: the new \(\lambda_{k-1}\) is smaller, since \(\lambda_{k-1}^{k-2}=\lambda_k^{k-1}/n_k\). The process stops by \(k=2\), where \(n_2\le n_1n_2/g\). At the stopping value put \(\lambda=\lambda_k\) and \(I_i=\lfloor8\lambda/n_i\rfloor\). Use coordinates
\[
               x_{\boldsymbol\nu}=U_{\boldsymbol\nu}-1,\qquad
               U_{\boldsymbol\nu}=\prod_{i\le k}u_i^{\nu_i},
\]
for \(0\le\nu_i\le I_i\), other than \(\boldsymbol0\). With \(R=\prod_{i\le k}(I_i+1)-1\) we have
\[
        8^k\lambda/g\le R+1\le9^k\lambda/g,\quad
        \sum I_i h(u_i)\le8k\lambda,\quad
        \lambda/g\le(P/g^r)^{1/(r-1)}.
\]
All monomials are distinct by independence, and all are congruent to 1 modulo \(G\) as rational units.

At each selected place (the numerator and denominator support plus infinity), take a smallest local monomial as anchor. If this is 1, use the coordinate forms. Otherwise use the anchor coordinate itself and replace every other coordinate by its difference from the anchor. The frames are independent and the forms have list height zero. The product of all monomial norms cancels by the product formula; the total penalty for the anchor is at most \(\exp(\sum I_i h(u_i))\). At infinity this uses positivity, \(|A-B|\le\max(A,B)\) for positive \(A,B\); the nonarchimedean inequality is the same. All omitted places give max norm at most one, with the places dividing \(G\) contributing a product of at most \(1/G\). Thus the normalized product is at most
\[
          H(x)^{-R}\exp\left(\sum I_i h(u_i)-Rg\right).
\]
We have \(\log H(x)\le\sum I_i h(u_i)+O(1)\), and \(Rg-\sum I_i h(u_i)\ge\log H(x)\) for sufficiently large \(g\) by the grid constants. Also \(\log H(x)\ge\max_{i\le k} h(u_i)\), using the ratios \((u_i^2-1)/(u_i-1)=u_i+1\).

The failure of (1) ensures \(R\ll_r(P/g^r)^{1/(r-1)}\), which is at most an arbitrarily small fixed multiple of \(\log_2\rho/\log_3\rho\) by increasing the initial constant. All effective multipliers at the grid and relation steps are then \(\rho^{o(1)}\); the first relation's coefficient log heights are \(\exp(O(R))=\rho^{o(1)}\). Both height thresholds are bounded by \(N\rho^{-1+o(1)}\), smaller than \(g\), since \(N/g\le P/g^r\ll_r(\log_2\rho/\log_3\rho)^{r-1}\). The subspace theorem gives a nonzero polynomial relation among the grid monomials after collecting the constant term, with the same bound on coefficient log heights. Formula (3) gives distinct monomials with ratio height \(<g\). But their ratio is a positive rational \(A/B\ne1\), in lowest terms, with \(A\equiv B\bmod G\), so \(h(A/B)\ge\log|A-B|\ge g\). This contradiction proves (1).

## Orders and actual square witnesses

For (2), the congruence lattice of the \(g_i\) in \(\mathbb Z^r\) has determinant \(D=|\langle g_i\bmod Q\rangle|\). Choose \(r\) independent vectors at the successive minima; their product of Euclidean lengths is \(O_r(D)\) by Minkowski's second theorem. The corresponding positive rational units are independent, each \(1\bmod Q\), with height products \(P\ll_{g_i}D\). Each height is at least \(\log Q\). If \(D>(\log Q)^{r+1}\) the result is immediate. Otherwise the maximal height is between \(\log Q\) and \(O((\log Q)^2)\), by dividing the product bound by the other heights. The support is fixed, so \(\log_2\rho\asymp\log_3 Q\) and \(\log_3\rho\asymp\log_4 Q\). Apply (1) with \(G\) at least \(Q\) and rearrange.

For example, if \(2,|c|\) are multiplicatively independent and \(p^e\mid 2^n+c\) for \(p\nmid2c\), the group generated by \(2,|c|\bmod p^e\) lies in \(\langle2,-1\rangle\), hence has order at most \(2\operatorname{ord}_{p^e}(2)\). Formula (2) bounds that order from below effectively at scale \((e\log p)^2\log_3(p^e)/\log_4(p^e)\). If the order has not lifted from modulo \(p\), this is an actual tame-rank restriction on the repeated divisor. Also for \(r\) fixed shifts with independent odd-part valuation vectors, a prime power shared by all \(2^{n_i}+c_i\) is bounded by (1) using the rational powers \((2^{n_i}/c_i)^2\). Their independence follows from the odd valuations. Neither application rules out an isolated square of unrestricted order.

As another application, if the same prime power owns all \(2^{n_i}-c_i\) with \(2,|c_1|,\ldots,|c_{r-1}|\) independent, possibly at different rows, all these bases lie in \(\langle2,-1\rangle\) modulo that power. The rank-\(r\) bound (2) then directly constrains its order; the shifts \(+3\) and \(+5\), for instance, give rank three. For a common nonlifting witness, writing \(d=\operatorname{ord}_p(2)\), (2) implies
\[
              \log p\ll_r d^{1/r}
                       \left(\frac{\log_3 d}{\log_2 d}\right)^{(r-1)/r},
\]
with fixed-base constants. To invert, if \(\log p\) is smaller than \(d^{1/(2r)}\) the bound is immediate, and otherwise the corresponding iterated logarithms are comparable. This concerns genuine contacts, not candidate primes admitted only by a tame sieve.

For factorials, fix \(r\) distinct shifts \(c_i\) or allow repetitions, with \(c_i\ne0\), and row starts \(m_i\asymp X\). When the units \((m_i!/c_i)^2\) are multiplicatively independent, (1) gives
\[
 \log\gcd_i |m_i!+c_i|
   \ll_{r,\mathbf c} X\log X
                      \left(\frac{\log_4 X}{\log_3 X}\right)^{(r-1)/r}.
\]
In fact the support mass is \(O(X)\) by Chebyshev, while the maximal logarithmic height is \(\asymp X\log X\); for the relevant monotone large range the weaker lower bound \(\rho\gg\log X\) suffices for this saving. Independence holds, for example, if the sorted rows are separated by a fixed positive fraction of \(X\), taking a prime between successive rows and one below the first row, all avoiding the fixed shifts. The valuation matrix is triangular with nonzero diagonal. Single-row factors are not bounded by this argument.

There is a lag-only consequence, uniform in how large the rows themselves are. After discarding the bounded power of 2 when \(c\) is even, if two or more rows \(2^{n_i}+c\) share a divisor \(G\), and \(2,|c|\) are multiplicatively independent, put \(\Delta=\gcd_{i>1}|n_i-n_1|\) for distinct rows. Then \(-c\in\langle2\bmod G\rangle\), so \(|\langle2,|c|\bmod G\rangle|\le2\operatorname{ord}_G(2)\le2\Delta\). This gives the effective shared-factor bound
\[
             \log G \ll_c \sqrt{\Delta\,\frac{\log_3\Delta}{\log_2\Delta}}
\]
for large \(\Delta\), with a bounded contribution at small \(\Delta\). If \(c\) and \(-c\) are mixed, double the lags, since a sign change gives \(2^{n_i-n_j}\equiv-1\bmod G\). More generally, when several independent fixed shifts all share a factor and at least one shift is sampled twice, the order is bounded by the gcd of all nonzero same-shift lags (double an opposite-sign lag). Apply the same inversion in the rank of the independent bases to give a power \(1/r\) of that lag. These are genuine large repeated-factor exclusions; they do not assert that an isolated row has no square divisor.

## A separate singleton consequence for sparse cofactor representations

Let \(p\nmid 2c\) be an actual square witness for \(2^n+c\), with \(Q=(2^n+c)/p^2\). Suppose \(Q=\sum_{j=1}^w \epsilon_j V_j\), where the \(V_j\) are positive rational \(S\)-units for a fixed finite \(S\) not containing \(p\), \(\epsilon_j=\pm1\), and there is no zero digit subsum (one can delete any such subsum). Then
\[
       n\ll \exp(\exp(O((w+2)\log(w+2))))
                   (1+\log p+\log(2|c|)+\textstyle\sum_{\ell\in S}\log\ell).
\]
Indeed the relation between \(2^n,c\) and all \(p^2\epsilon_j V_j\) is nondegenerate. A zero subsum cannot contain just one of \(2^n,c\) because their values are units modulo \(p\) and all other terms vanish modulo \(p^2\); containing both would leave a zero digit subsum. Apply the all-pairs form of (3) to compare \(2^n\) with 1. In particular for each fixed \(\delta>0\) and \(p\le\exp(n^{1-\delta})\) such a cofactor needs \(\gg_{\delta,c,S}\log_2n/\log_3n\) summands. This works with any fixed radix \(b\ge2\), not necessarily related to 2, by taking each monomial \(V_j=b^{e_j}\) and bounded digit coefficients. A signed representation with distinct positions and nonzero digits of magnitude less than \(b\) has no zero digit subsum by considering the least position modulo \(b\); finitely many primes \(p\mid b\) can be excluded from this assertion. There are stronger elementary binary bounds for small \(p\), but this argument applies to arbitrary fixed support. The same proof for \(Q=(n!+c)/p^2\), \(p>n\), introduces support mass \(O(n)\), giving a quantitative bound \(\gg\log_3 n/\log_4 n\) when \(\log p=O(n)\). These are necessary conditions on individual witnesses and do not exclude arbitrary cofactors.
