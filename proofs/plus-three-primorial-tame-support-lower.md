# A matching lower bound for tame support on primorial strides

*AI-assisted proof note.* A Dedekind-GRH result about actual tame support. It isolates a limitation of one-row square estimates based on counting only supporting primes. It does not show any ordinary square at a high prime, nor any uniform least exponent for a tame hit.

For \(B\to\infty\), let \(M\) be any positive integer supported on primes at most \(B\), with no restriction on exponents. There is an absolute \(\gamma>0\) such that uniformly for \(B\le P^\gamma\), assuming GRH for the Dedekind zeta functions of the fields specified below, there are
\[
 \gg \frac{P}{\log P\log B}
\]
primes \(P<p\le2P\) for which
\[
 d_p=\operatorname{ord}_p 2=(p-1)/2,\quad
 e_p=\operatorname{ord}_p(-3)=(p-1)/6,\quad
 v_3(d_p)=1,\quad
 p\not\equiv1\bmod\ell\quad(5\le\ell\le B,\ \ell\text{ prime}).
\tag{1}
\]
In particular \(2^{M u}+3\) is divisible by each such \(p\) for some \(u\ge1\): \(d_p\) is odd and \(\gcd(M,d_p)\in\{1,3\}\), so the subgroup of order \(e_p\) is contained in \(\langle2^M\rangle\). If \(3\mid M\), as in a boosted primorial, then \(\operatorname{ord}_p(2^M)=e_p\) exactly, and the unique tame multiplier phase modulo \(e_p\) is reduced, as \(-3\) generates the subgroup. Therefore an admissible \(u\) can even be prime by Dirichlet's theorem.

## A fixed Frobenius class with large first-level support

Work in \(E_0=\mathbb Q(\zeta_3,2^{1/3},(-3)^{1/3})\). Its degree over \(\mathbb Q(\zeta_3)\) is \(9\): for odd exponent 3, a positive radical of \(2^a3^b\) in an abelian cyclotomic field must be rational because it has only one real conjugate, hence the Kummer kernel is trivial. The commutator in \(E_0/\mathbb Q\) is the full radical subgroup: the nontrivial cyclotomic element acts by \(-1\) on \(\mathbb F_3^2\). Thus \(E_0\cap\mathbb Q(\zeta_{72})=\mathbb Q(\zeta_3)\). In the compositum \(E=E_0\mathbb Q(\zeta_{72})\) of degree \(216\), impose the following conjugacy-invariant condition \(\mathcal C\):
- \(p\equiv7\bmod72\);
- on the two cubic roots, the radical coordinates are \((u,v)\) with \(u\ne0\), \(v=0\).

The cyclotomic automorphism fixes \(\zeta_3\) as \(7\equiv1\bmod3\), so these two vectors are both allowed. Conjugation scales them by the same sign, hence this is a nonempty conjugacy class union of size 2 and density \(1/108\). These conditions imply \(v_2(p-1)=v_3(p-1)=1\). Also \(2\) is a square (since \(p\equiv7\bmod8\)) but not a cube, and \(-3\) is both a square (because \(p\equiv1\bmod3\)) and a cube.

For squarefree \(m\) on primes \(\ell\ge5\), \(E\) and \(\mathbb Q(\zeta_m)\) are linearly disjoint: the former is ramified only at 2,3, the latter only at primes dividing \(m\), so their common field is unramified at all finite primes and hence trivial. The condition \(\mathcal C\) together with \(p\equiv1\bmod m\) has exact density \(1/(108\varphi(m))\). The Dedekind-GRH Chebotarev error in the prime interval is \(O(\sqrt P\,m^{O(1)}(\log(Pm))^{O(1)})\) by the effective theorem (the error can actually be made \(O(\sqrt P\log(Pm))\) here: there are only two elements and root discriminant is logarithmically bounded). See [an explicit standard formulation, Theorem 2.3](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/25D6EF9E08627D9EC8BE29188F4B84D8/S0008414X00025438a.pdf/div-class-title-the-square-sieve-and-the-lang-trotter-conjecture-div.pdf).

Apply the lower linear sieve to the sequence \(p-1\) on these \(p\), with local \(g(\ell)=1/(\ell-1)\) at \(\ell\ge5\) and small fixed positive-power level \(D=P^\nu\). Choose \(\gamma\) small enough that \(\nu/\gamma\) is larger than the lower-sieve threshold and the summed Chebotarev remainders are \(o(P/(\log P)^2)\). The dimension-one product is \(\asymp1/\log B\). Thus \(p\equiv7\bmod72\), the indicated cubic conditions, and \(p\not\equiv1\bmod\ell\) for all \(5\le\ell\le B\) hold together on \(\gg P/(\log P\log B)\) primes.

## Remove the remaining index factors

For either \(b=2\) or \(b=-3\), an extra prime index divisor \(q>B\) means \(q\mid(p-1)/\operatorname{ord}_p b\). We show that the number of these among the already sifted primes is \(o(P/(\log P\log B))\). Put \(L=\log P\) and fix a sufficiently large absolute \(J\), e.g. \(J=4\).

1. For \(B<q\le\sqrt P/L^J\), \(p\) splits in \(\mathbb Q(\zeta_q,b^{1/q})\), of degree \(q(q-1)\) and logarithmic root discriminant \(O(\log(2q))\). The [Grenié–Molteni smoothed bound](https://arxiv.org/pdf/1312.4465) gives \(O(P/(q(q-1)L)+\sqrt P)\) split primes per field, since a split \(p\) gives all degree-one prime ideals to the nonnegative smoothed count. Sum to get \(O(P/(B L)+P/L^{J+1})\).

2. For \(\sqrt P/L^J<q\le \sqrt P L^J\), write \(p=q m+1\). Apart from ignoring the fixed Frobenius class for an upper bound, \(m\) must avoid \(0\bmod\ell\) for \(5\le\ell\le B\), and \(qm+1\) must avoid \(0\bmod\ell\) for all sieve primes \(\ell\le z=P^\tau\), \(\ell\ge5\), where \(\gamma<\tau\) is sufficiently small. The two residues are distinct and \(q>z\). Upper Selberg sieve over an interval of length \(O(P/q)\) therefore gives
\[
 \#m\ll P/(q\,L\log B).
\]
For detail, the density is \(2/\ell\) through \(B\) and \(1/\ell\) afterwards, so the product is \(\asymp1/(\log z\log B)\). Use a level \(D_0=z^{C_0}\) with \(C_0\) an absolute sufficiently large constant; the normalized full divisor product has expected \(\log d=O(\log z)\), so its truncation through \(D_0\) retains a positive fraction. At squarefree \(d\) the interval error is at most \(2^{\omega(d)}\). Choosing \(\tau\) small in terms of \(C_0\) makes the weighted remainder negligible even with crude polynomial bounds on weights. The sum of \(1/q\) over these prime \(q\) is \(O(\log L/L)\), by dyadic prime counting; the middle total is \(O(P\log L/(L^2\log B))\). This second sifting factor is needed for uniform polynomial \(B\); plain Brun–Titchmarsh on \(p\equiv1\bmod q\) would leave a loglog loss at the largest \(B\).

3. For \(q>\sqrt P L^J\), the order of \(b\) is at most \(2\sqrt P/L^J\). All the corresponding primes divide a product of the nonzero \(b^r-1\) through that order cutoff. Its logarithm is \(O(P/L^{2J})\), hence there are \(O(P/L^{2J+1})\) such primes.

All these losses are \(o(P/(L\log B))\) as \(B\to\infty\). Apply them for both bases. The first-level class conditions force exactly the stated 2- and 3-parts of the indices, and the exclusion of \(p\equiv1\bmod\ell\) through \(B\), plus the three ranges above, excludes every other index prime factor. The two exact orders in (1) follow.

## What this says about the ordinary-square method

The [boosted primorial sieve](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/plus-three-primorial-polynomial-density-one.md) upper-bounds tame support by \(O(P/(\log P\log B))\) under Dedekind GRH, and for a square at an ordinary prime then uses one wild residue modulo \(p\), charging each supporting \(p>X\) at most one multiplier \(u\le X\). The result above matches the *support* bound even when the tame multiplier class must be reduced (for \(3\mid M\)); the order \(P/(\log P\log B)\) cannot be improved merely by better counting all primes admitting a tame phase. Any improved actual ordinary-square floor bound in that range therefore needs new information about the location of the tame phase in the initial sample, about the relevant primes' ordinary/nonordinary status, or about the wild matching digit. The theorem certifies no primes as ordinary and gives no square witnesses.

## Exact asymptotic in the subpower primorial range

If \(B=P^{o(1)}\) and \(B\to\infty\), the same proof gives the exact asymptotic for the **specified class** satisfying (1) and \(p\equiv7\bmod72\):
\[
 (1+o(1))\,\frac{\mathrm{Li}(2P)-\mathrm{Li}(P)}{108}
 \prod_{\substack{5\le\ell\le B\\\ell\ {\rm prime}}}
       \left(1-\frac1{\ell-1}\right)
 \ \sim\ \frac{C_2 e^{-\gamma_{\rm E}}}{27}\frac{P}{\log P\log B},
\]
where \(C_2=\prod_{\ell\ge3}(1-(\ell-1)^{-2})\) is the twin-prime Euler product and \(\gamma_{\rm E}\) is Euler's constant. The fixed positive-power sieve level satisfies \(\log D/\log B\to\infty\), so the upper and lower linear sieve functions both tend to 1 (all summed Chebotarev errors remain negligible). The exact orders account for all and only the deleted high-index primes within the base sieve: with the prescribed mod 72 and cubic restrictions, their only possible extra index factors are \(q>B\). Conversely those exact orders force the same cubic restrictions. Finally
\[
 1-1/(\ell-1)=(1-1/\ell)(1-(\ell-1)^{-2}),
\]
and Mertens with 2,3 removed contributes \(3e^{-\gamma_{\rm E}}/\log B\), while removing the \(\ell=3\) factor from \(C_2\) multiplies by \(4/3\). For \(B\) an actual fixed small power of \(P\), the proof only claims the uniform \(\gg\) lower bound.

## Moving offsets: uniform reduced tame support throughout the usual stride

For \(n=A+Mu\), replace the target by \(b_A=-3/2^A\). For **every** integer \(A\), including moving ones, the same tame-support lower bound is uniform in \(A\). In the fixed cubic Frobenius class replace \(v=0\) by \(v\equiv A u_{\rm Kum}\bmod3\) with \(u_{\rm Kum}\ne0\). This still specifies two elements and depends only on \(A\bmod3\). On these primes \(b_A\) is square and cube; deleting the high index factors for base 2 alone already yields the asserted tame support (and identical asymptotic for the subfamily with \(d=(p-1)/2\) under subpower \(B\)).

For the stronger **reduced multiplier** conclusion just delete high index factors for \(b_A\) as well. This is uniform when \(\log(2+|A|)=o(\log P)\), including *all* offsets \(0\le A<M_B\) for the original \(B=(\log P)^a\), \(a<1\), since \(\log M_B=O(B)\). Specifically, rank-one \(q\)-Kummer fields for \(b_A\) have degree \(q(q-1)\) because the valuation at 3 is 1, and have \(\log\operatorname{rd}\ll\log q\) uniformly in \(A\). They ramify only at \(2,3,q\). At any finite \(\ell\), over the maximal unramified local subfield a uniformizer has Eisenstein polynomial; the valuations of distinct derivative monomials are in distinct residue classes modulo the ramification degree \(e\), so the different exponent is at most that of the leading monomial, \(e-1+e\,v_\ell(e)\). This and \(e\mid q(q-1)\) give the claimed root-discriminant bound without the (nonuniform) naive polynomial coefficient height.

The small-\(q\) bounds are unchanged. Extend the middle band through \(\sqrt{P(1+|A|)}L^J\). The interval for \(m\) still has length at least \(P^{1/2-o(1)}\), so the same double sieve applies. The prime \(q\)-reciprocal sum in this enlarged band is
\[
 O\!\left(\frac{\log(2+|A|)+\log\log P}{\log P}\right)=o(1),
\]
uniformly for any allowed bound \(\log(2+|A|)\le\eta(P)\log P\) with \(\eta(P)\to0\). Above the enlarged band, the order is at most \(R_0=2\sqrt P/(\sqrt{1+|A|}L^J)\). The logarithm of the product of the cleared numerators of \(b_A^r-1\), \(r\le R_0\), is \(O((1+|A|)R_0^2)\), so the old large-\(q\) bound \(O(P/L^{2J+1})\) remains valid. The count therefore still gives the two exact orders
\[
 \operatorname{ord}_p2=(p-1)/2,\qquad
 \operatorname{ord}_p(-3/2^A)=(p-1)/6,
\]
with a reduced prime multiplier whenever \(3\mid M\). For subpower \(B\) the same exact constant applies, uniformly over the subpower offset range, in the specified mod-72 subfamily. No estimate on the least prime parameter in this moving congruence class is implied.


## The companion sign

For \(2^{A+Mu}-3\), there is a simpler subfamily: impose \(p\equiv23\bmod24\), of density \(1/8\). This makes both 2 and \(3/2^A\) squares modulo \(p\), gives \(v_2(p-1)=1\), and removes 3 from \(p-1\). No cubic Kummer condition is needed for the initial sieve. After excluding \(p\equiv1\bmod\ell\) for \(5\le\ell\le B\), delete the remaining large index primes for base 2 by the same three ranges. This gives the uniform tame-support lower bound for every \(A\); when \(\log(2+|A|)=o(\log P)\), delete the large index primes for \(3/2^A\) as well. Both orders are then \((p-1)/2\), coprime to any \(B\)-smooth \(M\), so the multiplier class is reduced without an extra assumption on \(M\). For subpower \(B\to\infty\), the asymptotic for this specified subclass is
\[
    \frac{C_2e^{-\gamma_{\rm E}}}{2}\,
        \frac{P}{\log P\log B},
\]
since the same Euler product is multiplied by the base density \(1/8\) instead of \(1/108\). Like its \(+3\) counterpart, this only concerns first-level support.
