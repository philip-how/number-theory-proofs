# A harmonic conflict bound for simultaneous dyadic square factors

*AI-assisted proof note. This uses the independently checked Dedekind extended Riemann hypothesis through the ordinary-prime supply in the preceding fixed-shift theorem. It concerns terms with many square factors, not squarefree infinitude.*

The [earlier integer-exponent theorem](shifted-powers-many-prescribed-valuation-primes.md) reaches the stronger order of `log H / log log H` for fixed depth bounds. The argument here uses a direct first-moment estimate for conflicts; it gives an explicit logarithmic coefficient and permits growing prescribed depths. The [polynomial-size compatibility lemma](shifted-prime-index-polynomial-square-pools.md#2-polynomial-sized-compatible-collections-by-bruntitchmarsh-alone) also gives a shorter route to the earlier stronger count.

Let \(A>0\), \(B\ne0\) be fixed coprime integers and put \(U_n=A2^n+B\). Call an odd prime ordinary if \(2^{p-1}\not\equiv1\bmod p^2\).

**Theorem.** Fix \(0<\eta<0.00387\). For every sufficiently large \(H\), every interval of \(H\) consecutive positive exponents contains \(H^{1-o(1)}\) exponents \(n\) at which at least \(\eta\log\log H\) distinct ordinary primes divide \(U_n\) to **exactly** the second power. The same statement holds with 2 replaced by any fixed integer valuation \(e\ge2\). All the primes can be taken in
\[
 Y<p\le \exp\!\left(\frac{\log H}{(\log\log H)^2}\right)
\]
for any prescribed fixed cutoff \(Y\). More generally the selected primes admit independently prescribed valuations \(1\le e_p=o(\log\log H)\), uniformly in \(p\), by changing the final exponent class.

In particular, for each \(c\ne0\), the number of distinct ordinary prime-square divisors of \(2^n+c\) is unbounded, with maximal order at least \(0.00387\log\log N\) in the lower-limit sense for \(n\le N\). For any fixed number and prescribed exact depths, there is an entire positive-density arithmetic progression of such exponents.

## 1. Supply of tame congruences

Let \(\mathcal D\) be the ordinary primes \(p\nmid 2AB\) with \(-B/A\in\langle 2\bmod p\rangle\). The [fixed-shift recurrence theorem](dyadic-every-fixed-shift-recurring-squares.md), including its rational-target and stronger density extensions, gives lower relative natural density greater than \(0.00387\) for \(\mathcal D\). Its input is the checked Dedekind ERH and the ordinary-prime determinant lower bound. The same note explains the Hooley tail: outside a set of arbitrarily small upper relative density the residual index \((p-1)/d_p\), with \(d_p=\operatorname{ord}_p(2)\), is bounded by a fixed \(K\). Thus for any \(\eta<\delta<0.00387\) we can keep a subset \(\mathcal D_K\subseteq \mathcal D\) of lower relative density exceeding \(\delta\) and with \(d_p\ge (p-1)/K\). For each \(p\in\mathcal D_K\) there is one tame residue \(a_p\bmod d_p\) with \(p\mid U_n\).

Averaging tame hits alone can supply many compatible residues: the expectation is at least the divergent sum of \(1/p\) over this prime set. But the lifted orders involve the primes themselves, and \(p\mid d_q\) can spoil the lift even if the tame congruences agree. We bound the number of these conflicts before lifting.

## 2. A sparse conflict graph

For \(Y<p\le X\) in \(\mathcal D_K\), let \(n_0\) range uniformly modulo the least common multiple of the \(d_p\). Let \(V(n_0)\) count its tame hits. Partial summation yields
\[
  \mathbb E V=\sum_{Y<p\le X,\;p\in\mathcal D_K}\frac1{d_p}
       \ge(\delta-o(1))\log\log X.
\]
Among the hits put an edge between \(p<q\) when \(p\mid d_q\). The reverse direction is impossible since \(d_p<p\). The probability both endpoints are present is either 0, if incompatible, or \(\gcd(d_p,d_q)/(d_pd_q)\).

Here is a uniform bound for the edge contribution. For \(m\ge2\), trivial summation on \(q=1+jm\) up to \(m^2\), followed by partial summation with [Montgomery–Vaughan's Brun–Titchmarsh inequality](https://doi.org/10.1112/S0025579300004708) above \(m^2\), gives
\[
 \sum_{\substack{q\le X,\ q\ {\rm prime}\\q\equiv1\bmod m}}\frac1q
 \ll \frac{1+\log m+\log\log(3X)}{\varphi(m)}.
\]
Indeed for \(t\ge m^2\) the logarithm \(\log(t/m)\) in Brun–Titchmarsh is at least \(\tfrac12\log t\); the first range costs \(O((1+\log m)/m)\).

Expand \(\gcd(d_p,d_q)=\sum_{s\mid d_p,\ s\mid d_q}\varphi(s)\). If an edge exists then \(p\mid d_q\), so a summand with \(s\mid d_q\) forces \(q\equiv1\bmod ps\), since \(s\mid d_p<p\). Also \(1/d_q\le 2K/q\). Using \(\varphi(ps)=(p-1)\varphi(s)\) and \(ps<p^2\), the expected number of edges incident from the smaller endpoint \(p\) is at most
\[
 \frac{2K}{d_p}\sum_{s\mid d_p}\varphi(s)
                 \sum_{\substack{q\le X\\q\equiv 1\bmod ps}}\frac1q
 \ll K^2\,\frac{\tau(p-1)}{p^2}\big(1+\log p+\log\log(3X)\big).
\]
Let \(E(n_0)\) be the edge count. Since \(\tau(p-1)\le2\sqrt{p-1}\), both prime sums with weights \(\tau(p-1)/p^2\) and \(\log(p)\tau(p-1)/p^2\) converge. Choose \(Y\) sufficiently large, raising any originally prescribed cutoff. Then \(\mathbb E E\) costs less than \((\delta-\eta)\log\log X\), with a strict margin. Thus for some \(n_0\), the number of hits minus the number of edges exceeds \(\eta\log\log X\) with a strict coefficient margin. Deleting a vertex of each remaining edge leaves at least this many tame hits and **no** cross-divisibility \(p\mid d_q\).

## 3. Independent exact lifts

Keep any \(k\) of the surviving primes and put \(D=\operatorname{lcm}_{p}d_p\) over these primes. The class \(n\equiv n_0\bmod D\) retains every tame hit, and \(\gcd(D,\prod_p p)=1\). Each ordinary prime satisfies
\(\operatorname{ord}_{p^{e+1}}(2)=d_pp^e\) for every \(e\ge0\), by the standard lifting-the-exponent identity. In the given tame residue there is one solution mod \(d_pp^{e_p-1}\) for divisibility by \(p^{e_p}\), and exactly one of its \(p\) lifts mod \(d_pp^{e_p}\) also gives divisibility by \(p^{e_p+1}\). Select any of the other lifts. This sets a residue mod \(p^{e_p}\) for each prime independently. CRT now combines these residues with \(n\equiv n_0\bmod D\) to give one progression of exact simultaneous valuations, of period at most
\[
             D\prod_p p^{e_p}\ \le\ X^{\sum_p(e_p+1)}.
\]

For \(H\) large take \(X=\exp(\log H/(\log\log H)^2)\). Then \(\log\log X=(1-o(1))\log\log H\), so the strict margin above permits keeping \(k=\lceil\eta\log\log H\rceil\) primes. The period is \(H^{o(1)}\) for any allowed valuations, giving \(H^{1-o(1)}\) exponents in every interval as asserted. An exponent for which \(U_n=0\) cannot occur in this exact-valuation class.

The conflict argument works without change for any specified progression \(n\equiv a\bmod m\) on which a positive-density supply of ordinary tame witnesses is already known: discard \(p\mid m\), replace \(d_p\) by \(d_p/\gcd(d_p,m)\) in the progression coordinate, and use the same estimates since \(m\) is fixed and the new order still divides \(p-1\). In particular the exponent classes established in the preceding proof inherit unbounded simultaneous square counts, with the coefficient given by their own witness density.

## Positive and negative dyadic-power targets

If \(-B/A=\pm2^u\) with \(u\in\mathbb Z\), the number of simultaneous prescribed exact square factors can be increased to \(\gg_{A,B,e}\log H/\log\log H\) on a progression meeting every exponent interval of length \(H\), using primes \(p\ll\log H\). For target \(+2^u\), every tame congruence just says \(n-u\equiv0\bmod d_p\), so all are compatible. For target \(-2^u\), every witness has \(d_p\) even. Within a group with a common \(h=v_2(d_p)\) all tame congruences \(n-u\equiv d_p/2\bmod d_p\) are compatible: they assert \(n-u\equiv 2^{h-1}\bmod2^h\) and divisibility by each odd part of \(d_p\).

In either case the positive lower relative prime density permits restricting, for every large \(X\), to \(\gg X/\log X\) witnesses in \([bX,X]\) for some fixed \(b>0\), using the prime number theorem with \(b\) sufficiently small. For the negative target discard the primes with \(v_2(d_p)\) above a sufficiently large constant, at a cost bounded by the prime density in one class mod a fixed power of 2, and keep the most populous remaining \(h\). The conflict graph now has bounded degree: an outgoing edge from \(p\) requires \(q=jp+1\) with \(j\le 1/b\), and an incoming edge at \(q\) requires each such \(j\) to determine \(p\). A greedy independent set retains a fixed proportion; after trimming to \(k\asymp X/\log X\), the exact-lift period has logarithm at most \((e+1)k\log X=O_e(X)\). Take \(X\) a suitably small fixed multiple of \(\log H\). The nonexact analogue for these signed pure powers also has an elementary route via fixed, compatible tame ranks and direct lifting; the ordinary-prime supply here permits arbitrary exact depths.

## Scope

This goes beyond counting infinitely many different witnesses on different rows: many of them are present on the **same** row and can be lifted to individually prescribed depths. It does not show that the complementary rows are finite, or that the proportion of rows with many witnesses tends to one. The analogous factorial fixed-shift and dyadic squarefree-infinitude questions are not addressed.
