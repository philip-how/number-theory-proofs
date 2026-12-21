# An upper bound for composite divisors of shifted factorials (Erdős #1073)

*AI-assisted proof note, 21 December 2026. The arguments were checked in separate AI review passes; no independent human review or priority claim. This is a partial result for a related actual-factorial problem. Neither Erdős #1073 nor the fixed-shift squarefreeness cases of #1102 are resolved.*

For \(x>1\), let
\[
 A(x)=\#\{u\le x:\ u\text{ composite},\ u\mid n!+1\text{ for some }n\ge1\}.
\]
We prove
\[
 \boxed{\displaystyle \limsup_{x\to\infty}\frac{A(x)\log x}{x}<0.538.} \tag{1}
\]
This improves the \(O(x/\sqrt{\log x\log\log x})\) upper bound in [Bhav Jain's December 12 preprint, §3](https://github.com/BhavJain07/open-problems-results/blob/main/results/erdos-1073/paper/main.tex) ([archived paper](https://zenodo.org/records/25141004)). Jain's elementary truncated divisor argument is the starting point; the extra ingredients are separating by \(\Omega(u)\) and the previously established prime-averaged factorial fibre bound.

There is also a stronger upper bound for the subfamily of divisors containing a repeated prime. Let \(A_e(x)\) count the members of \(A(x)\) divisible by \(p^e\) for at least one prime \(p\), for a fixed integer \(e\ge2\). Then
\[
 A_e(x)\le x\exp\left[-(\gamma_e-o(1))\sqrt{\log x\,\log\log x}\right],
 \qquad
 \gamma_2=\sqrt{5/6},\quad \gamma_e=\sqrt{2(e-8/5)}\quad(e\ge3). \tag{2}
\]
These bounds concern the union of actual divisors of factorial values. In particular, (2) is **not** a count of rows with isolated square-prime owners, nor is it stronger than the trivial \(\pi(\sqrt x)\) bound when restricted just to divisors of the form \(p^2\).

All logarithms below are natural, and \(L=\log x,\ S=\sqrt{L\log L}\).

## 1. Truncated divisor counts

Every prime factor of \(n!+1\) exceeds \(n\), and
\[
 \Omega(n!+1)\le n
\]
for \(n\ge2\), since \(n!+1\le(n+1)^n\). Here \(\Omega\) counts prime factors with multiplicity. Regard the at most \(n\) prime-factor occurrences of \(n!+1\) as individually labelled. Every divisor with \(\Omega=j\) can be obtained by choosing \(j\) labels, though different subsets may give the same divisor.

For \(n\le L\), the total number of divisors even without a size restriction is at most \(2^n\), so all these rows together give \(O(L2^L)=x^{\log 2+o(1)}\) possible divisors. The row \(n=1\) has no composite divisor. For \(n>L,\ 1\le X\le x\), write
\[
 J=\left\lfloor \frac{\log X}{\log(n+1)}\right\rfloor .
\]
The number of divisors of \(n!+1\) of size at most \(X\) is at most
\[
 \sum_{j=0}^{J}\binom{n}{j}
 \le (J+1)(en/J)^J, \tag{3}
\]
when \(1\le J\le n/2\), where the \(e\) in the binomial bound is Euler's number. If \(J=0\) there is only the divisor 1. Indeed all its prime factors exceed \(n\), so \(j\le J\); the binomial coefficients increase up to \(n/2\). For \(n>L\), \(J\le L/\log L<n/2\) eventually. Taking logs of (3),
\[
 \log\#\{v\le X:v\mid n!+1\}
 \le \log X-J\log J+O(J+\log(J+1)). \tag{4}
\]

Set \(K=\lceil3\sqrt{L/\log L}\rceil\). If \(\Omega(u)>K\) and \(u\le x\) is counted by \(A(x)\), then
\[
 n<P^-(u)\le x^{1/K}=\exp((1/3+o(1))S).
\]
For these rows with \(n>L\), using \(X=x\) in (3) gives \(J\ge(3+o(1))\sqrt{L/\log L}\). The expression \(J\log J-O(J+\log(J+1))\) is bounded below by \((3/2-o(1))S\) uniformly in this range (use monotonicity for sufficiently large \(J\)). Summing (4) over the at most \(\exp((1/3+o(1))S)\) rows shows the entire contribution from \(\Omega(u)>K\) is at most
\[
 x\exp(-(7/6-o(1))S). \tag{5}
\]

## 2. Separating the smaller least-prime ranges

Use the [previous factorial fibre estimate](factorial-average-residue-multiplicity-resultants.md), specifically its equation (1). With
\[
 m_p=\#\{1\le n<p:n!\equiv-1\pmod p\},
\]
it gives \(\sum_{Y\le p\le2Y}m_p\ll Y^{8/5}\), hence \(\sum_{p\le z}m_p\ll z^{8/5}\) by a dyadic sum. It counts physical rows and applies to this directed unit target. The proof there uses sliding triples and nonzero polynomial resultants; it does not assert independence of factorial residues. Only this bound (not tighter logarithmic factors) is needed.

For \(2\le k\le K\), fix a real \(C>3/5\) and set
\[
 z_k=x^{1/(k+C)}.
\]
Suppose \(u\) has \(\Omega(u)=k\), least prime divisor \(p\le z_k\), and a factorial witness \(n\). Then \(n<p\), \(p\mid n!+1\), and \(u/p\) is a divisor with \(k-1\) prime-factor occurrences of \(n!+1\). For each such \(p,n\) there are at most \(n^{k-1}\le p^{k-1}\) possibilities. Consequently the number of these \(u\) is bounded by
\[
 \sum_{p\le z_k}m_p p^{k-1}
 \ll z_k^{k+3/5}
 =x\exp\left(-\frac{(C-3/5)L}{k+C}\right).
\]
Summing \(k\le K\) makes this \(o(x/L)\), since \(L/(K+C)\asymp S\). Even the trivial \(m_p\le p\) would give this argument for \(C>1\), and thus the order bound \(A(x)\ll x/\log x\) without the average fibre theorem; the fibre bound sharpens the constant.

For the remaining \(k\le K\), every prime factor of \(u\) exceeds \(z_k\). If such a \(u\) is nonsquarefree, it lies among the multiples of \(q^2\) with \(q>z_K\). There are at most \(x\sum_{j>z_K}j^{-2}=O(x/z_K)=o(x/L)\) of these, **across all** \(k\le K\).

## 3. The higher least-prime region and an explicit limsup constant

It remains to upper bound all squarefree integers \(u\le x\) with exactly \(k\) primes exceeding \(z=z_k\), without imposing the factorial condition. Each of the \(k\) primes is at most
\[
 x/z^{k-1}=z^{1+C}.
\]
Order the \(k\) distinct primes arbitrarily. Each squarefree integer has \(k!\) such orderings. Denote the first \(k-1\) by \(p_i\) with product \(P\). For these primes the number of final choices is at most \(\pi(x/P)\) when \(x/P\ge z\), and zero otherwise. Allowing repeated primes in the upper count is harmless. By the prime number theorem upper bound,
\[
 B_k(x)\le \frac{O(x)}{k!\log z}
 \left(\sum_{z<p\le z^{1+C}}\frac1p\right)^{k-1}
 \ll_C \frac{x}{L}\frac{(k+C)D_C^{k-1}}{k!}, \tag{6}
\]
with a constant \(D_C\) depending only on \(C\), since the prime harmonic sum over this range is bounded uniformly by Mertens' theorem and \(z_K\to\infty\). This estimate is summable in \(k\), uniformly as \(x\) increases.

For each **fixed** \(k\), keep the constraint \(P\le x/z\) and use the uniform asymptotic upper estimate \(\pi(x/P)\le(1+o(1))x/[P\log(x/P)]\) for \(x/P\ge z\). Set \(s_i=\log p_i/\log z-1\). Mertens' prime harmonic measure on \(0\le s_i\le C\) converges weakly to \(ds_i/(1+s_i)\). The tensor product convergence applies to the bounded integrand on the closed simplex \(\sum_i s_i\le C\), since its boundary has zero limiting measure. On that simplex
\[
 \log(x/P)=\frac{L}{k+C}\left(1+C-\sum_i s_i\right)\ge\frac{L}{k+C}.
\]
Therefore
\[
 \limsup_{x\to\infty}\frac{B_k(x)L}{x}
 \le b_k(C):=\frac{k+C}{k!}
 \int_{\substack{s_i\ge0\\\sum_{i=1}^{k-1}s_i\le C}}
 \frac{\prod_{i=1}^{k-1}ds_i}
 {\left(1+C-\sum_{i=1}^{k-1}s_i\right)\prod_{i=1}^{k-1}(1+s_i)}. \tag{7}
\]
For \(k=2\), direct integration gives \(b_2(C)=\log(1+C)\). For \(k\ge3\), put \(s_k=C-\sum_{i<k}s_i\). Then \(\prod_{i=1}^k(1+s_i)\ge1+C\), and the simplex volume is \(C^{k-1}/(k-1)!\), so
\[
 b_k(C)\le \frac{(k+C)C^{k-1}}{k!(k-1)!(1+C)}. \tag{8}
\]
Combining (5), the smaller least-prime bounds, and (6) permits summation of the fixed-\(k\) limits (7): first truncate at any fixed \(k_0\), and then make the tail arbitrarily small by (6). We get
\[
 \limsup_{x\to\infty} A(x)L/x\le\sum_{k\ge2}b_k(C).
\]
Let \(C\downarrow3/5\), using continuity of each integral and uniform summability from (8) on a compact interval of positive \(C\). Already (8) gives a bound below \(0.542\).

Here is a slightly tighter numerical certificate. For \(C=3/5\), the complete homogeneous polynomials \(h_m\) in \(s_1,\ldots,s_k\) give the absolutely convergent expansion
\[
 \prod_i(1+s_i)^{-1}=\sum_{m\ge0}(-1)^m h_m(s_1,\ldots,s_k).
\]
Since \(\sum_i s_i=C\) and all \(s_i\ge0\), \(\,h_{m+1}\le C h_m\). Truncation at \(m=16\) is thus an upper bound. For a monomial with total degree \(m\) the simplex integral is
\[
 \int \prod_{i=1}^k s_i^{a_i}\prod_{i<k}ds_i
 =\frac{C^{m+k-1}\prod_i a_i!}{(m+k-1)!}.
\]
Summing over weak compositions of \(m\) gives rational upper bounds for \(b_3(C),\dots,b_6(C)\). The remaining \(k\ge7\) tail is bounded by (8); its ratio of successive terms is at most \(1/50\). The [rational arithmetic verifier](../checks/factorial-composite-divisor-bound.py) checks the sum of these upper bounds and a rational upper bound for \(\log(8/5)\) is less than \(269/500=0.538\) (in fact below \(0.537961\)). The finite composition recursion, table entries, denominator divisibility and scaled integer inequalities are also [kernel-checked in Lean 4.29.0](../formal/FactorialCompositeDivisor/BUILDING.md), independent of the Python rational verifier. The analytic estimates and integral formulas are not formalized. This proves (1).

## 4. Repeated-factor divisors

Fix an integer \(e\ge2\). The previous section already gives a stretched-exponential saving for nonsquarefree integers; weighting a designated repeated prime improves its exponent. For each counted \(u\) choose any \(q\) with \(q^e\mid u\). Overcounting choices is allowed. Let \(a>0\) be fixed; the primes \(q>\exp(aS)\) contribute at most
\[
 x\sum_{j>\exp(aS)}j^{-e}
 \ll_e x\exp(-(e-1)aS). \tag{9}
\]
For smaller \(q\) we have \(n<q\), and the rows \(n\le L\) remain negligible by the earlier divisor bound. Otherwise \(v=u/q^e\mid n!+1\) and \(v\le X=x/q^e\), where \(X=x^{1-o(1)}\). Use (4) with
\[
 J=\left\lfloor\frac{L-e\log q}{\log(n+1)}\right\rfloor
 \ge\frac{L-e\log q}{\log q}-1 .
\]
In a dyadic \(q\)-band \(Y\le q<2Y\) with \(\log Y=tS,\ t\) in any compact positive subinterval of \((0,a]\), monotonicity and this lower bound give, uniformly,
\[
 J\log J-O(J+\log(J+1))\ge (1/(2t)-o(1))S.
\]
For each \(q\), the number of rows is at most \(m_q\), regardless of depth \(e\). Applying the average fibre estimate to the band, the count of \(u\) is at most
\[
 \begin{aligned}
 &x\exp[-(1/(2t)-o(1))S]\sum_{Y\le q<2Y}m_q q^{-e}\\
 &\qquad\ll x\exp[-((e-8/5)t+1/(2t)-o(1))S]. \tag{10}
 \end{aligned}
\]
There are \(O(S)\) bands, which does not affect the exponent. The range \(\log q\le\epsilon S\) has instead a uniform lower binomial saving of \((1/(2\epsilon)-o(1))S\) because the same lower bound on \(J\) holds. Its weighted sum \(\sum_q m_q q^{-e}\) converges, using the dyadic estimate and \(e>8/5\). Take any sufficiently small fixed \(\epsilon>0\) to dispose of this range.

For \(e=2\), choose \(a=\sqrt{5/6}\), below the minimizer of \(2t/5+1/(2t)\). The infimum over \(0<t\le a\) is \(2a/5+1/(2a)=a\) and matches (9). For \(e\ge3\), write \(d=e-8/5>0\); the infimum of \(dt+1/(2t)\) over all \(t>0\) is \(\sqrt{2d}\). Choose \(a\ge\sqrt{2d}/(e-1)\) in (9). Combining (9) and (10) proves (2).

### Scope

The bound in (1) is still far above the \(x^{o(1)}\) question of Erdős, and above Jain's heuristic scale \(\sqrt x/(\log x)^2\). The counting reduction leaves simultaneous directed factorial contacts at two or more comparably large primes as the key obstruction. A bound on the number of nonsquarefree **composite divisors** cannot by itself rule out a single squared prime in every factorial row. No fixed translate of the factorials is proved infinitely often squarefree here.


## 5. Simultaneous shift menus and reciprocal tails

The same conclusions apply with a fixed finite menu of nonzero signed shifts, or even a subpower-size cumulative menu, if one counts **rough composite divisors**, meaning every prime divisor is greater than the witnessing row \(n\).

More generally let \(\mathcal C_n\subseteq\mathbb Z\) be a finite menu with \(|c|\le n^B\) for a fixed \(B\), omit every zero value \(n!+c=0\), and suppose
\[
 \left|\bigcup_{n\le Y}\mathcal C_n\right|\le Y^{\eta+o(1)}
 \quad\text{for some fixed }\eta\ge0.
\]
Let \(A_{\mathcal C}(x)\) count composite \(u\le x\) for which \(P^-(u)>n\) and \(u\mid n!+c\ne0\) for some label \((n,c)\), and let \(A_{\mathcal C,e}(x)\) be its prime-power subfamily as before. Put \(C_0=3/5+\eta\). Then
\[
 \limsup_{x\to\infty}\frac{A_{\mathcal C}(x)L}{x}\le\sum_{k\ge2}b_k(C_0), \tag{11}
\]
with \(b_k\) as in (7), and
\[
 A_{\mathcal C,e}(x)\le x\exp[-(\gamma_{e,\eta}-o(1))S],
 \qquad
 \gamma_{e,\eta}=
 \begin{cases}
 (e-1)/\sqrt{2C_0},& e-1\le 2C_0,\\
 \sqrt{2(e-1-C_0)},& e-1>2C_0.
 \end{cases} \tag{12}
\]
In particular for \(\eta=0\) the very same upper constant \(0.538\) and repeated-factor exponents (2) hold for the union across all the permitted shifts, without multiplying that constant by the number of shifts.

To verify the modifications, the rough part of \(|n!+c|\) has at most \(n\) prime-factor occurrences for sufficiently large \(n\), uniformly in \(c\): \(|n!+c|<(n+1)^n\) and every rough prime is at least \(n+1\). The finitely many earlier nonzero values contribute a finite constant. For \(n\le L\) the bound \(L^{1+\eta+o(1)}2^L\) replaces \(L2^L\). For (5) take \(K=\lceil A\sqrt{L/\log L}\rceil\), with any fixed \(A>\sqrt{2(\eta+1)}\). There are \(\exp(((\eta+1)/A+o(1))S)\) labels below the cutoff \(n\le x^{1/K}\), versus a binomial saving \((A/2-o(1))S\), so the large-\(k\) contribution is still negligible.

In a prime band \(Y\le p<2Y\), every relevant label has \(n<p<2Y\). If \(p\mid n!+c\), then \(p\nmid c\). For each fixed \(c\) the earlier average fibre estimate holds with the same absolute constant, irrespective of the unit target \(-c\bmod p\). Summing over the cumulative union of shifts for \(n\le2Y\) bounds the total number of contact labels \((p,n,c)\) by \(Y^{8/5+\eta+o(1)}\). Dyadic summation gives the analogous bound for \(p\le z\). Consequently the lower least-prime count becomes \(z_k^{k+C_0+o(1)}\); with \(C>C_0\) it has a uniform stretched-exponential saving for all \(k\le K\). The upper least-prime region is exactly the same as before, independent of the menu. This proves (11), taking \(C\downarrow C_0\).

For (12), replace the dyadic exponent in (10) by
\[
 (e-1-C_0)t+\frac1{2t}.
\]
For the tiny \(\log q\le\epsilon S\) region the total weighted contact sum is at most \(\exp((\max(0,C_0-(e-1))\epsilon+o(1))S)\) by dyadic summation, while the uniform binomial saving is \((1/(2\epsilon)-o(1))S\). Choose \(\epsilon\) small. On the other hand (9) is unchanged. If \(e-1\le2C_0\), take \(a=1/\sqrt{2C_0}\); the exponent in (10) is decreasing on \((0,a]\), even if its linear coefficient is negative, and its value at \(a\) equals \((e-1)a\). Otherwise \(d=e-1-C_0>0\) and the unrestricted infimum is \(\sqrt{2d}\); take \(a\ge\sqrt{2d}/(e-1)\). This gives (12).

For fixed positive squarefree \(c\) and sufficiently large \(n\), \(M_{n,c}=n!/c+1\) is integral and all its prime factors exceed \(n\): every prime at most \(n\) still divides \(n!/c\) after removing just the fixed squarefree divisor \(c\). Its prime factors and their multiplicities correspond exactly to the rough part of \(n!+c=cM_{n,c}\), because all primes of \(c\) are at most \(n\) and \(M_{n,c}\) is coprime to \(c\). Thus (11)–(12) bound actual composite divisors of the normalized shifted factorials simultaneously for any fixed finite collection of \(c\). This is a counting statement about divisors, not a fixed-shift squarefree-infinitude theorem.

One further consequence of (12) is convergence of the weighted reciprocal sum
\[
 \sum_{\substack{u\text{ counted by }A_{\mathcal C,e}\\u\ge3}}
 \frac{\exp(\theta\sqrt{\log u\log\log u})}{u}<\infty
 \qquad (0\le\theta<\gamma_{e,\eta}).
\]
Indeed split into \(e^j\le u<e^{j+1}\) (here the base is Euler's number); the contribution of each block is at most a constant times \(\exp(-(\gamma_{e,\eta}-\theta-o(1))\sqrt{j\log j})\), and these bounds are summable. This even yields a stretched-exponentially small reciprocal tail with any smaller exponent. It does not preclude infinitely many individual squared-prime owners.


## 6. Comparison with an optimal tame-fibre estimate (conditional)

Even a much stronger bound on individual-prime congruences would not directly give the conjectured order of \(A(x)\). For example **if**
\[
 \sum_{p\le Y} \#\{1\le n<p:n!\equiv-1\pmod p\}
 \ll Y(\log Y)^B
\]
for any fixed \(B\ge0\), then the same counting approach gives
\[
 A(x)\ll_B \frac{x\log\log x}{(\log x)^2}.
\]
This assumption is not proved here. Retain the earlier cutoff \(K\), choose \(D>B+4\) fixed, and for \(2\le k\le K\) set \(\log z_k=(L-D\log L)/k\). The lower least-prime count is then
\[
 \ll z_k^k(\log z_k)^B\le x L^{B-D},
\]
negligible after summing over \(k\). The high nonsquarefree and large-\(k\) contributions are again negligible. For the remaining all-large squarefree tuples, each prime is at most \(z_k^{1+C_k}\), where
\[
 C_k=\frac{kD\log L}{L-D\log L}.
\]
This tends uniformly to zero for \(k\le K\). The prime number theorem with its classical error term gives the prime harmonic sum on \([z_k,z_k^{1+C_k}]\) as \(O_D(C_k)\) uniformly: the error \(O(\exp(-c\sqrt{\log z_k}))\) is smaller than the least \(C_k\), of order \(\log L/L\). Thus (6) is bounded by \(O_D(xk/L)\, (D' k\log L/L)^{k-1}/k!\) for some fixed \(D'\). Using \(k!\ge(k/\exp(1))^k\), its sum is \(O_D(x\log L/L^2)\), by a geometric series. Further polynomial improvement requires using the actual joint congruence at several prime factors rather than just reducing the single-prime fibre exponent.
