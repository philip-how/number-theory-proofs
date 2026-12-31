# A density-one two-core monomial semigroup bank for ordinary recurring square divisors

This is a moving-parameter result about genuine recurring square divisors of fixed shifted dyadic targets after the cores are chosen. It is not a resolution of fixed-shift squarefree infinitude in Erdős #1102. The distinctive feature is that **one common bank of ordinary prime witnesses works individually for every monomial in the chosen cores, with no bound on its exponents**, rather than estimating one polynomial target at a time by a multiplicative-character bound (which would not apply to arbitrary repeated-root powers), or varying suitable power exponents for one fixed core. No common exponent across distinct witness primes is claimed.

The only recent analytic input is Ogarko, arXiv:2612.36233v2 (24 December 2026), Proposition 7.1, https://arxiv.org/pdf/2612.36233, used as stated. Additional inputs are finite Chebotarev for fixed 2-adic fields, the classical Ford theorem on divisors of shifted primes (Theorems 1(v) and 6, https://annals.math.princeton.edu/2008/168-2/p01, in the explicit form of Agrawal–Pollack Proposition 4.3, https://www.pollack-math.net/nearprimitive.pdf), and the additive large sieve. No GRH or density theorem for the full primitive-root set is used.

## Statements

There is an absolute fixed \(\epsilon>0\) such that, for every sufficiently large integer \(H\) and any two intervals \(I,J\) of \(H\) consecutive positive integers, except at most \(O(H^{2-\epsilon}\log H)\) pairs \((m_1,m_2)\in I\times J\), one can find a bank of
\[
\gg H^\epsilon/\log H
\]
distinct ordinary odd primes \(p\asymp\sqrt H\), with even \(\operatorname{ord}_p(2)\), depending on the pair but **not** on monomial exponents. For every choice of integers \(a,b,v\ge0\), both signs, and every prescribed exact depth \(e\ge2\), each bank prime gives infinitely many positive \(n\) with
\[
v_p(2^n\pm 2^v m_1^a m_2^b)=e .
\]
The exponent progressions can differ by prime, sign and target. All targets are fixed legitimate integers once the pair and monomial exponents are chosen, and the recurrence is genuine modulo the corresponding prime powers. There is no inference of an all-prime squarefree or nonsquarefree covering.

There is a one-core version: except \(O(H^{3/4-\epsilon/2}\log H)\) integers \(m\) in any interval \(I\) of \(H\) positive integers, at least \(\gg H^{1/4+\epsilon/2}/\log H\) shared ordinary primes work individually for every target \(\pm2^v m^a\) with arbitrary \(a,v\ge0\). In particular the exceptional set of **bases** \(m\) for which even one arbitrary positive power \(m^a\) is eventually good is sparse by a uniform power saving. It follows that the number of perfect-power eventually-good shifts \(c\le X\) (with \(c=m^a\), \(m,a\ge2\)) is
\[
O\big(X^{3/8-\epsilon/4}(\log X)^2\big).
\]
This last statement is unconditional given the cited ordinary determinant theorem and applies uniformly over the otherwise unbounded exponent \(a\), not a fixed-polynomial estimate.

## 1. A uniformly large even-order ordinary bank

Let \(N_e\) be ordinary primes for base 2 whose tame order \(d_p=\operatorname{ord}_p(2)\) is even. We first obtain, for all sufficiently large \(Q\), \(\gg Q/\log Q\) such primes in a subband of \([Q/11,Q]\). The even-order primes have natural prime density \(17/24\). For completeness: \(p\equiv3,5\bmod8\) contributes \(1/2\), since 2 is nonsquare; \(p\equiv7\bmod8\) has odd order; for \(k=v_2(p-1)\ge3\), exact density \(2^{-k}\), the half-log of 2 is uniform modulo \(2^{k-1}\) by the full \(2^{k-1}\)-radical group of \(\sqrt2\) over the cyclotomic base (its fourth root is not in any abelian field). The odd-order fraction in that stratum is \(2^{-(k-1)}\). Including \(p\equiv7\bmod8\), the odd-order density is \(1/4+\sum_{k\ge3}2^{-k}2^{-(k-1)}=7/24\). The untested high-\(k\) tail is bounded by the elementary congruence densities, so passage from these finite Chebotarev strata to the exact density is valid.

Ogarko's determinant profile is
\[
F(t)=\max(0,\min(11t/12-1,t/3,1-t/12)),\quad
I=\int F=1728/385,\quad R/I<0.5254231,
\]
supported on \([12/11,12]\) with maximum \(4/5\). Its Proposition 7.1 gives \(\sum_{p\in W}F(p/n)\log p\le(R+o(1))n\) for Wieferich primes \(W\). Subtracting this inequality from the profile on all even-order primes, whose natural density is known, gives
\[
\sum_{p\in N_e}F(p/n)\log p\ge((17/24)I-R-o(1))n
\]
with strictly positive coefficient. Taking \(n=\lfloor Q/12\rfloor\) and dividing by \((4/5)\log Q\) yields \(\gg Q/\log Q\) even-order ordinary primes between \(Q/11\) and \(Q\), up to O(1) rounding endpoints.

We can additionally require \(d_p>Q^{1/2+\epsilon}\) for some fixed absolute \(\epsilon>0\), small enough. First remove all \(d_p\le Q^{1/2-\epsilon}\). Such primes divide \(\prod_{1\le j\le Q^{1/2-\epsilon}}(2^j-1)\), whose logarithm is \(O(Q^{1-2\epsilon})\). Since each \(p\asymp Q\) contributes \(\gg\log Q\), their number is negligible. Next, if \(Q^{1/2-\epsilon}<d_p\le Q^{1/2+\epsilon}\), then \(p-1\) has a divisor in that range. In Ford's bound, take \(y=Q^{1/2-\epsilon}, z=Q^{1/2+\epsilon}\), with \(\epsilon<1/6\), and write \(z=y^{1+u}\). The relative upper proportion of such shifted primes among primes up to \(Q\) is
\[
O\left(u^\eta(\log(2/u))^{-3/2}\right),\qquad
\eta=1-(1+\log\log2)/\log2>0.
\]
As \(\epsilon\downarrow0\), \(u=2\epsilon/(1/2-\epsilon)\downarrow0\). Choose a fixed \(\epsilon\) so small that this loss is less than half the available \(N_e\) count. Thus for all sufficiently large Q, there remain \(\gg Q/\log Q\) primes \(p\asymp Q\), ordinary and even-order, with \(d_p>Q^{1/2+\epsilon}\). By finite subdivision of \([Q/11,Q]\), retain a subband of ratio at most 2 with that same cardinality (changed absolute constant).

Take \(Q=\lfloor\sqrt H\rfloor\), and denote this bank by \(P\). It depends only on H, not on actual parameter values or their monomial exponents.

## 2. One-dimensional large sieve, simultaneous over all power exponents

For each \(p\in P\), define the periodic indicator
\[
f_p(m)=\mathbf 1_{\{m\bmod p\in\langle2\bmod p\rangle\}},\qquad
\delta_p=d_p/p,\qquad g_p(m)=f_p(m)-\delta_p.
\]
Thus \(g_p\) has mean zero mod \(p\) and Fourier energy
\[
\sum_{a\bmod p,\ a\ne0}|\widehat g_p(a)|^2
=\delta_p(1-\delta_p)\le\delta_p
\]
for the normalized additive Fourier transform. Fractions \(a/p\) with \(a\ne0\), distinct primes \(p\le Q\), and distinct numerators modulo one, have mutual circular separation at least \(Q^{-2}\). The dual additive large sieve consequently gives, uniformly for arbitrary complex coefficients \(z_p\) and any interval \(I\) of H consecutive integers,
\[
\sum_{m\in I}\left|\sum_{p\in P}z_p g_p(m)\right|^2
\ll (H+Q^2)\sum_{p\in P}|z_p|^2\delta_p.
\]
This is the only Fourier estimate needed below.

The sum \(\mu_1=\sum_{p\in P}\delta_p\) satisfies
\[
\mu_1\gg Q^{1/2+\epsilon}/\log Q
\gg H^{1/4+\epsilon/2}/\log H .
\]
Take \(z_p=1\). The number of \(m\in I\) with \(\sum f_p(m)<\mu_1/2\) is at most
\[
O((H+Q^2)/\mu_1)=O(H^{3/4-\epsilon/2}\log H)
\]
by Chebyshev. For each remaining base, there are at least \(\mu_1/2\) distinct bank primes for which \(m\bmod p\in\langle2\rangle\). Because \(d_p\) is even, \(-1\in\langle2\rangle\) too. Every target \(\pm2^v m^a\) for all \(a,v\ge0\) therefore belongs to \(\langle2\rangle\) modulo each of these same primes. No union bound over the exponents is required.

Ordinary lifting and exact recurrences are justified in §4 below. It follows immediately that any base \(m\ge2\) for which even one \(m^a\) with \(a\ge2\) is eventually good must lie in the displayed sparse exceptional set for every applicable interval \(I\). For \(c=m^a\le X\) sum this count over \(2\le a\le\log_2 X\), using \(m\le X^{1/a}\). The \(a=2\) term is \(O(X^{3/8-\epsilon/4}\log X)\); all higher exponents together cost at most an additional factor \(O(\log X)\) by the monotone bound. If \(X^{1/a}\) is below the fixed large-H threshold, simply bound the number of bases by that threshold. This proves the perfect-power count. Multiple possible power representations only overcount and cause no issue.

## 3. Two-dimensional variance with one common bank

For a pair \((m_1,m_2)\) let
\[
W(m_1,m_2)=\sum_{p\in P} f_p(m_1)f_p(m_2),\qquad
\mu_2=\sum_{p\in P}\delta_p^2.
\]
Since \(p\le Q\), \(d_p>Q^{1/2+\epsilon}\), and \(|P|\gg Q/\log Q\),
\[
\mu_2\gg Q^{2\epsilon}/\log Q\gg H^\epsilon/\log H.
\]
Write
\[
W-\mu_2=A(m_1)+A(m_2)+B(m_1,m_2),\qquad
A(m)=\sum_p\delta_p g_p(m),\qquad
B(m_1,m_2)=\sum_p g_p(m_1)g_p(m_2).
\]
For either interval of length H, the large sieve above with \(z_p=\delta_p\) gives
\[
\sum_{m\in I}|A(m)|^2\ll(H+Q^2)\sum_p\delta_p^3
\le(H+Q^2)\mu_2.
\]
For B, fix \(m_2\), apply the same inequality in \(m_1\) with \(z_p=g_p(m_2)\), and then sum over \(m_2\in J\):
\[
\sum_{m_1\in I,m_2\in J}|B(m_1,m_2)|^2
\ll(H+Q^2)\sum_p\delta_p \sum_{m_2\in J}|g_p(m_2)|^2.
\]
Because \(g_p\) is periodic and its mean square over a period is \(\delta_p(1-\delta_p)\), the inner sum is at most \((H+p)\delta_p\), including the possibly incomplete final period. Hence
\[
\sum_{I\times J}|B|^2\ll(H+Q^2)(H+Q)\mu_2\ll H^2\mu_2.
\]
The two linear sums contribute the same order after multiplication by H, so \(|x+y+z|^2\le3(|x|^2+|y|^2+|z|^2)\) gives
\[
\sum_{I\times J}|W-\mu_2|^2\ll H^2\mu_2.
\]
Consequently the exceptional count for \(W<\mu_2/2\) is
\[
O(H^2/\mu_2)=O(H^{2-\epsilon}\log H).
\]
This derivation uses only a one-dimensional dual large sieve twice, not a conjectural independence of multiplicative residue conditions.

For every other pair, the common bank consists of its \(W\ge\mu_2/2\) primes for which *both* bases are in the cyclic subgroup generated by 2. The subgroup also contains \(-1\), so it contains every monomial \(\pm2^v m_1^a m_2^b\) for arbitrary nonnegative exponents. The same simultaneous assertion would hold for integer-exponent rational monomials away from denominators, since the subgroup is closed under inverses, but only positive integer shifts are needed here. No growth restriction on the integer exponents is used; the bank is common to the entire multiplicative semigroup.

## 4. From tame subgroup membership to actual exact recurring square divisors

For any fixed target \(C=\pm2^v m_1^a m_2^b\) and any prime in its common bank, \(-C\in\langle2\bmod p\rangle\) and \(p\nmid C\). The prime is ordinary, so
\[
\operatorname{ord}_{p^e}(2)=d_p p^{e-1}\qquad(e\ge1)
\]
by binomial lifting of \(2^{d_p}-1\) at order exactly one. This equals the order of the full inverse image of the tame subgroup under reduction mod \(p\). Hence \(-C\) is a power of 2 mod \(p^e\) for every \(e\), and exactly one class mod \(d_p p^{e-1}\) solves \(2^n+C\equiv0\bmod p^e\). Among its \(p\) lifts to classes mod \(d_pp^e\), exactly one also solves the next-level congruence; the other \(p-1\) give exact \(v_p(2^n+C)=e\). Every such class recurs at arbitrarily large positive exponents \(n\). This argument is independent of all target exponents.

Because the original prime bank is in a ratio-at-most-2 interval, for distinct bank primes \(p,q\) we have \(p\nmid q-1\) and \(q\nmid p-1\) (the only possible \(q-1=p\) would make \(q=p+1>2\) even). Each square-divisor progression has period \(p d_p\), and the intersection of two such progressions has either density zero or at most \(1/(pq\max(d_p,d_q))\). The ratio of that possible intersection density to the \(p\)-progression density \(1/(p d_p)\) is at most \(1/q\). Thus for every fixed target the union of its square-divisor progressions from the common bank has density at least
\[
\left(1-O(1/\log Q)\right)\sum_{p\text{ in common bank}}\frac1{p d_p}
\]
by Bonferroni and \(\sum_{q\in P}1/q\ll1/\log Q\). The density here exists since this is a *finite* periodic union. For the two-core bank it is in particular \(\gg H^{\epsilon-1}/\log H\), uniformly in the monomial exponents once the cores are chosen, using \(p,d_p\le Q\) and the bank size. This is a lower bound on the lower density of *nonsquarefree* terms of a fixed target obtained from its bank; it does not assert a density for the full infinite witness set.

The proof is unconditional in the sense of the named preprint/standard analytic inputs. Its density-one conclusion leaves a sparse possible exceptional set of bases or pairs, and does not by itself settle any specified fixed shift. No external priority claim is asserted.
