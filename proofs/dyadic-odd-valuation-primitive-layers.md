# Odd-valuation primitive factors of \(2^{2^s u}+1\)

*Research note, 16 December 2026. AI-assisted derivation; no priority claim. This does not settle the fixed-shift squarefree question in [Erdős problem #1102](https://www.erdosproblems.com/1102).*

**Prior-work correction and a pointwise simplification.** [Granville, Theorem 1](https://arxiv.org/pdf/1212.6306#page=2) supplies a primitive prime of odd valuation for every \(2^m-1\) with \(m>1\), except \(m=6\). With \(m=2^{s+1}d\) this is an odd-valuation primitive prime in the corresponding cyclotomic layer. Its valuation transfers unchanged to \(2^{2^s u}+1\) unless \(p\mid u\), by LTE. Chosen primes for different \(d\) are distinct, so at most \(\omega(u)\) ranks are lost this way, and at most one from \(m=6\). In particular \(L_s(u)\ge\tau(u)-\omega(u)-1\), uniformly in \(s\). Also every \(d\ge\sqrt u\) transfers its prime (apart from the same exception): \(p>2d\), \((p,d)=1\) and \(pd>u\). These pointwise facts imply the normal and maximal layer counts and kernel lower bounds below by standard divisor estimates. The spectral proof is an alternative route to those bounds, not a priority or improvement claim.


For odd \(u\), let \(L_s(u)\) count the divisors \(d\mid u\) for which \(\Phi_{2d}(2^{2^s})\) supplies a prime \(p\) with \(\operatorname{ord}_p(2)=2^{s+1}d\) and odd valuation in the **whole** number \(2^{2^s u}+1\). Different such layers supply different primes. Let \(D_s(u)\) be the product of all primes of odd valuation in that number.

**Theorem.** For every \(0<\epsilon<1\), on a density-one subset of odd \(u\), simultaneously for every \(s\ge0\), at least \((\log u)^{\log 2-\epsilon}\) of the counted layers have \(d\ge u^{1-\epsilon}\). In particular each gives a different odd-valuation prime \(p>2^{s+1}u^{1-\epsilon}\), and
\[
(\log u)^{\log 2-\epsilon}\le L_s(u)\le(\log u)^{\log 2+\epsilon},
\qquad
\log D_s(u)\ge(\log u)^{1+\log 2-\epsilon}.
\]
Moreover, there is a sequence of squarefree odd \(u\to\infty\) on which, uniformly in \(s\),
\[
\log L_s(u)\ge(\log 2-o(1))\frac{\log u}{\log\log u},
\qquad
\log\log D_s(u)\ge(\log 2-o(1))\frac{\log u}{\log\log u}.
\]
The leading constant for the maximal layer count is sharp by \(L_s(u)\le\tau(u)\) and [Wigert's maximal-order bound](https://ramanujan.sirinudi.org/Volumes/published/ram35.html). The lower bound for \(D_s(u)\) is not an upper bound or a claim that the whole term is squarefree.

## 1. Filtering layers by a fixed quadratic character

Choose an auxiliary prime \(\ell>3\) with \(\ell\equiv3\pmod4\), and an odd prime \(q\mid 2^\ell-1\) with \((3/q)=-1\). Such a \(q\) exists because \(2^\ell-1\equiv7\pmod{12}\) and its Jacobi symbol with numerator \(3\) is \(-1\). The order of \(2\bmod q\) is exactly \(\ell\), so \(2\) is a square modulo \(q\). Put
\[
G=(\mathbf Z/\ell\mathbf Z)^\times/\{1,-1\},\qquad m=|G|=(\ell-1)/2.
\]
The function \(F:G\to\mathbf F_2\) defined by \(F(a)=1\) when \(( (1+2^a)/q)=-1\), and \(0\) otherwise, is well-defined: the symbol is unchanged by \(a\mapsto-a\). Its argument never vanishes modulo \(q\), since \(2\) has odd order. Also \(F(1)=1\) and \(F(3)=0\).

Write \((T_bF)(a)=F(ab)\) for \(b\in G\). If \(d\) is odd, squarefree and coprime to \(\ell\), then
\[
\Phi_{2d}(2^{2^s})=\prod_{e\mid d}(1+2^{2^s e})^{\mu(d/e)}
\]
for \(d>1\), and its quadratic nonresidue indicator is
\[
\left(\prod_{r\mid d\ {\rm prime}}(I+T_r)F\right)(2^s).
\]
The signs \(\mu(d/e)=\pm1\) make the same contribution to the quadratic character.

Since \(G\) is cyclic of odd order, translation diagonalizes over an algebraic closure of \(\mathbf F_2\). Fix a nontrivial translation character with a nonzero component of \(F\); its order is some \(e_0>1\) dividing \(m\). Call a prime *usable* if it lies in a reduced class modulo \(\ell\) outside the kernel of this character. The proportion of usable classes is \(\rho=1-1/e_0\). On the chosen component, \(I+T_r\) multiplies by a nonzero scalar whenever \(r\) is usable.

Suppose \(u\) has \(t\) distinct usable odd prime factors, and reserve \(m-1\) of them in a fixed class \(g\) generating \(G\). For each nonempty subset of the other usable primes, the associated vector \(V=\prod(I+T_r)F\) is nonzero. At any fixed \(a\in G\), at least one of \(((I+T_g)^j V)(a)\), \(0\le j<m\), is nonzero. The binomial change of basis from \(T_g^j\) to \((I+T_g)^j\) is triangular with diagonal 1; the evaluations \(T_g^j V(a)\) run over all the entries of \(V\). Adjoin the first \(j\) reserved primes to that subset. Taking \(a=2^s\) gives a nonsquare layer and keeps different initial subsets distinct. This construction works for every \(s\) using the same reserve, although the choice of \(j\) may depend on \(s\).

## 2. Transferring valuation parity to the whole term

For odd \(p\) of even order write \(\operatorname{ord}_p(2)=2^{j+1}d_p\) with \(d_p\) odd. The elementary cyclotomic valuation rule (by LTE and Möbius inversion, as in [the large-layer note](erdos-1102-large-cyclotomic-layers.md)) says that \(p\) can occur for color \(s\) only if \(j=s\), and only at ranks \(d_p,d_pp,d_pp^2,\ldots\). At \(d_p\) its valuation is \(v_p(2^{2^s d_p}+1)\); at every larger indicated rank it is one. Thus at a squarefree rank \(d\), an imprimitive \(p\) has \(d=d_pp\) and \(p>\sqrt{2d}\), because \(p\equiv1\pmod{2^{s+1}d_p}\). A primitive \(p\) has \(p>2d\); its valuation transfers unchanged to the whole term if \(p\nmid u\), by LTE.

One has
\[
\sum_{\substack{p\ \mathrm{prime}\\ \operatorname{ord}_p(2)\ \mathrm{even}}}\frac1{p d_p}<\infty.
\]
Indeed, for fixed \(j,d_p\) put \(H=2^{j+1}d_p\). The primes in this group divide \(2^{H/2}+1\) and have the form \(1+kH\). There are \(O(H)\) of them by the size of that integer. The distinct positive \(k\)'s give a sum of reciprocals \(O(\log(2H)/H)\) over the group. Divide by \(d_p\) and sum over \(j,d_p\).

Take any \(Y=Y(X)\to\infty\). For odd \(u\in[X,2X]\) the proportion divisible by \(p d_p\) for some \(p>\sqrt{2Y}\) is \(o(1)\), by this convergent series and a union bound. On the other rows there is no imprimitive prime in any squarefree layer \(d\mid u\) with \(d\ge Y\). And a primitive prime there cannot divide \(u\): since \((p,d)=1\), that too would imply \(pd\mid u\). Consequently each nonsquare layer of this size supplies an odd-valuation primitive prime in the whole term, with no cancellation in other layers. The exclusion is uniform in \(s\).

## 3. Density-one and extremal estimates

Fix \(\epsilon>0\) and an arbitrarily small error tolerance \(\xi>0\). For any fixed \(B\) choose \(\ell\equiv3\pmod4\) and \(\ell\equiv2\pmod r\) for every odd prime \(r\le B\), using Dirichlet's theorem. Then all prime factors of \(m\) exceed \(B\), so \(e_0>B\). Take \(B\) large and a fixed \(\kappa\in(0,1/3)\) small; both can depend on \(\epsilon,\xi\).

On a density-one subset of odd \(u\in[X,2X]\), the number \(t\) of distinct usable prime divisors is \((\rho+o(1))\log\log X\), and there are at least \(m-1\) distinct reserve-class prime divisors \(\le X^\kappa\). This is the standard normal order of the number of prime divisors in fixed progression classes: the reciprocal prime sum gives the mean, and the second moment of divisibility gives variance \(O(\log\log X)\) on primes up to \(X^{1/3}\). Larger primes add only a bounded number.

Let \(R(u)\) be the product of **all** usable prime divisors of \(u\) exceeding \(X^\kappa\). The mean of \(\log(u/R(u))\) over odd \(u\) in the interval is at most
\[
(\kappa+1/e_0+o(1))\log X.
\]
Indeed, the mean logarithmic contribution from small distinct primes is at most \(\kappa\log X+O(1)\) by the weighted prime harmonic sum. The corresponding sum for unusable reduced classes up to \(2X\) is \((1/e_0+o(1))\log X\) by the prime number theorem in fixed progressions and partial summation. Repeated factors add only \(O(1)\) in mean, from the convergent sum \(\sum_p\sum_{k\ge2}(\log p)/p^k\); the interval rounding errors are \(O(1)\). Fix \(0<\eta<\epsilon\). Choose \(1/B\) and \(\kappa\) sufficiently small compared with \(\xi\eta\). Markov's inequality then gives \(R(u)\ge u^{1-\eta}\) off a set of relative measure at most \(\xi+o(1)\).

Insist on all prime divisors of \(R(u)\) in the initial subsets of Section 1. There are \(O(1/\kappa)\) of them and the whole reserve can be chosen among primes \(\le X^\kappa\). Each initial subset, of which there are at least \(2^{t-m-O(1/\kappa)}\), gives a distinct nonsquare layer with \(d\ge u^{1-\eta}\). Use \(Y=X^{1-\eta}\) in Section 2. If \(B\) is also sufficiently large compared with \(1/\epsilon\), the number of layers is \((\log X)^{\rho\log 2+o(1)}\) or larger, with exponent strictly above \(\log 2-\epsilon\). Each associated \(p>2^{s+1}u^{1-\eta}\), in particular contributing at least \((1-\eta)\log u\) to \(\log D_s(u)\). Since \(\xi\) was arbitrary, the assertions hold on a density-one set. All these estimates are uniform in \(s\); no prime number theorem uniform in the auxiliary moduli is needed. For the upper bound for \(L_s(u)\), use the normal order of \(\log\tau(u)\), which also follows from that of \(\omega(u)\) since the mean contribution from repeated exponents is bounded. Combining dyadic intervals proves the first part of the theorem.

For the extremal claim, fix \((\ell,q)=(7,127)\) and let \(u\) be the product of all usable odd primes up to \(y\). There are \(t\sim \rho y/\log y\), and \(\log u\sim \rho y\). Reserve the fixed number of generator-class primes as before. At least half the subsets of the remaining primes have product at least the square root of their total product. Such \(d\) exceed \(y^2\) and hence cannot have an imprimitive prime: that would require a prime \(p\mid d\) with \(p>\sqrt{2d}>y\). A primitive prime cannot divide \(u\) either. Thus these at least \(2^{t-m}\) layers supply odd-valuation primitive primes, each contributing \(\gg\log u\) to \(\log D_s(u)\). The prime number theorem in the fixed usable classes gives the claimed constant \(\log 2\).

The density estimate applies in particular to almost all exponents \(n\) after writing \(n=2^s u\): handle bounded \(s\) and then let the bound on \(s\) increase. These certificates improve the size of the parity kernel on those rows. They do not distinguish valuation one from odd valuations at least three and give no bound eliminating an additional isolated square factor.


### Private primes in short exponent intervals

For a good exponent \(n=2^s u\), each selected prime has order \(2^{s+1}d\), with half-order \(2^s d\ge n^{1-\epsilon}\). If it divides another plus value, the difference of the exponents is a multiple of the full order. If it divides a minus value, the difference is an odd multiple of the half-order. Thus it occurs in no other plus value and in no minus value in an interval of exponent diameter \(<n^{1-\epsilon}\) around that row. In particular the good plus rows in any such common interval have independent squareclasses, even modulo the span of the minus rows in the interval. This is a private-coordinate statement for the good rows, not a claim of a uniform count of good rows in every short interval.

Related: [pointwise and selected-row kernel bounds](dyadic-kernels-golden-layer-certificates.md); [cyclotomic valuation rule in Jaswal, Lemma 2.1](https://hexagonmath.org/pdf/2612.00638v1).
