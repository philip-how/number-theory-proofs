# Exact GCD data in factorial comparison blocks

*AI-assisted proof note. This constructs comparison integers, not a squarefree infinitude result for actual factorials.*

Fix a finite set \(C\) of nonzero signed squarefree shifts and a fixed depth bound \(d_0\ge2\). Write \(N=n!\), \(A_j=(n+j)!/N\), and \(V_{j,c}(F)=A_jF+c\). For every sufficiently large \(n\) we may choose one \(F\) in
\[
                     N<F\le N+N^{1/5-\varepsilon}
\]
for some fixed \(\varepsilon>0\), and independently give each label either no new repeated prime or one new prime, of any specified exact valuation in \([2,d_0]\). These new primes are distinct across labels and can be in \((n^b,2n^b]\) for any fixed \(b>2\). Apart from explicitly pinned actual repeated factors and these new primes, every shifted comparison is squarefree at every prime.

There are two versions of the GCD data.

* **Exact selected GCDs:** preserve the entire GCD of the genuine values \(V_i(N),V_j(N)\) for every selected pair. In particular one may select all pairs on \(0\le j\le\lfloor\delta n^{1/3}\rfloor\), or all pairs of bounded lag on \(0\le j\le\lfloor\delta n\rfloor\), for sufficiently small fixed \(\delta>0\).
* **No new GCD factors in a larger block:** for \(0\le j\le\lfloor n^{2/3}\rfloor\), preserve the entire genuine GCD at every pair of any fixed bounded lag, and for *every* pair make the comparison GCD divide the genuine GCD. The block may in fact have proportional length: see the final section for \(0\le j\le\lfloor\delta n\rfloor\). No new common prime is introduced, even at the unselected pairs.

The same seed serves every row, preserving the consecutive factorial recurrence. It also preserves genuine first digits through \(\zeta n\log n\), their prescribed second digits through \(n\), and exact factorial valuations through \(n^\beta\), with fixed sufficiently small \(\zeta,\beta>0\), in the sense of the [original comparison construction](factorial-exact-recurrence-squarefree-patterns.md). The comparison need not preserve a genuine repeated prime that is not forced by pinned GCD data. When all pairs are selected, a repeated pinned prime is present at a label exactly when it was shared to repeated depth with some genuine other label. At that label its pinned exponent is the maximum of its exponents in the true pairwise GCDs.

## One extra digit preserves exact selected GCDs

Index a label by \(i=(j_i,c_i)\), abbreviate \(A_{j_i}\) to \(A_i\), and orient each pair so \(j_i\le j_k\). The marker
\[
                            M_{ik}=(A_k/A_i)c_i-c_k
\]
is a nonzero integer for distinct labels and large \(n\). It bounds every shared prime valuation independently of \(F\), because it is up to sign the difference of \(V_k(F)\) and \((A_k/A_i)V_i(F)\). Let the pinned prime set include the primes through \(T=\zeta n\log n\) and all prime factors of the selected markers.

For each pinned \(q>n\) put
\[
 s_q=\max\left(1,\ \max_{(i,k)\ {\rm selected}}
           \min\{v_q(V_i(N)),v_q(V_k(N))\}\right).
\]
An empty maximum contributes zero. Impose \(F\equiv N\bmod q^{s_q}\). In the next digit there is at most one lift modulo \(q^{s_q+1}\) per unit coefficient \(A_i\bmod q\) that would make \(v_q(V_i(F))>s_q\). If \(q\mid A_i\), it cannot divide \(V_i(F)\) at all since it does not divide its fixed \(c_i\). There are fewer than \(q\) labels for each block size here (choose \(\delta\) small in a linear block). Thus a lift exists that gives every label exactly
\[
                           v_q(V_i(F))=\min\{v_q(V_i(N)),s_q\}.
\]
The prescribed pairwise minima are unchanged, and every pinned valuation is at most its true value. At \(q\le n\), the original pinning modulo \(q^2\) and its stated deeper versions apply; shifted values there have valuations only zero and one for large \(n\), since the shifts are fixed squarefree numbers.

The extra modulus cost beyond the original small-prime budget is bounded by \(2\sum_{\text{selected }(i,k)}\log|M_{ik}|\). For each marker prime this follows from \(s_q\le \max_{\rm selected}v_q(M_{ik})\) when that maximum is positive. The cost is \(O_C((\delta n^{1/3})^3\log n)\) for all pairs on the shorter block and \(O_{C,K}(J\log n)\) for bounded lag \(K\) on a \(J\)-row block. The original CRT construction assigns new prime squares outside the pinned set and uses the large-square sieve to avoid any unintended ones. Its parameter margins survive, proving the first version. Outside the selected markers a selected pair cannot share a prime, so equality here is for full GCDs, not just their radicals.

## A sparse residue sieve for all unpinned shared primes

For the larger block write \(J=\lfloor n^{2/3}\rfloor\) and pin all bounded-lag edges as in the previous section. Let
\[
                            \mathcal B=\prod_{i<k}|M_{ik}|
\]
over *all* distinct pairs (using either orientation convention appropriate to the row order). Then \(\log\mathcal B=O_C(J^3\log n)\). Exclude all prime divisors of \(\mathcal B\) from the newly designated primes. There are only \(O_C(J^3)=O_C(n^2)\) such primes in the prescribed polynomial band, so the prime number theorem leaves more than enough choices for any fixed \(b>2\). For each designated prime impose the same exact-depth seed class as before. It cannot divide a second label because it divides no pair marker.

Let \(M\) be the combined pinned and designated modulus, and search for the seed in the earlier short interval \([N+Y/2,N+Y]\) with \(Y=N^a\) for a suitably chosen fixed \(a<1/5\). There are \(V=Y/(2M)+O(1)\) candidates in this class. For every unpinned prime \(q>T\) dividing \(\mathcal B\), forbid the seed residues modulo \(q\) at which at least two labels vanish. Write \(b_q\) for the number of forbidden residues. Each such residue accounts for a pair with \(q\mid M_{ik}\), and \(b_q=O_C(J)\). Consequently
\[
 \sum b_q=O_C(J^3),\qquad
 \mu:=\sum b_q/q=O_C(n/\log n),\qquad
 \mathcal D:=\prod_q(1-b_q/q)\ge e^{-2\mu}=N^{-o(1)} .
\]
The first bound charges prime divisors greater than \(T\) to the log height of their pair marker. The last uses \(b_q/q=o(1)\).

Truncate inclusion–exclusion at consecutive even and odd orders comparable to \(K_0n/\log n\), for sufficiently large fixed \(K_0\). In the independent residue model the difference between these bounds is at most \(\mu^k/k!\) at the intervening order \(k\). Taking \(K_0\) large makes that \(o(\mathcal D)\). For the actual seed count, the Chinese remainder theorem gives the same main term for each intersection with an absolute error of at most one per tuple of prescribed residues. Across the truncations the total absolute error is at most \((1+\sum b_q)^{O(k)}=\exp(O(n))\). Thus the graph-sieved seed count is \((\mathcal D+o(\mathcal D))V\), since \(V\) has a positive-power size in \(N\).

A square condition at an unpinned prime \(q\) and a specified label prohibits at most one seed residue modulo \(q^2\). If \(q\) also occurs in the graph sieve, this condition is either incompatible with graph survival, or one removes that factor while counting it; the remaining product is at most \(2\mathcal D\). Conditional on the one residue modulo \(q^2\), the same truncations and the same \(\exp(O(n))\) absolute counting error apply. Therefore for each such square condition, uniformly in \(q\), the intersection with graph survival has size
\[
                            O(\mathcal D V/q^2+\exp(O(n))).
\]
This conditional count is needed: subtracting an unconditional \(o(V)\) exceptional set would not justify an asymptotic on a set of size \(\mathcal D V\).

## Clearing the remaining squares

Write \(\theta=1/5-\eta\) for sufficiently small fixed \(\eta>0\) from [Pandey, arXiv v3, §2.1](https://arxiv.org/html/2401.13981v3#S2.SS1). That argument gives \(O(X^{\theta-\eta}\log X)\) integers in an interval of length comparable to \(X^\theta\) which have a square divisor with root above a sufficiently large constant times \(X^{\theta-\eta}\). Equations (1), (2), and (6) give this count of the bad large-divisor contribution before any cancellation in the squarefree sieve.

In the \(J=\lfloor n^{2/3}\rfloor\) block, \(\log A_i=o(\log N)\), and the bounded-lag markers and designated primes cost \(o(\log N)\). By taking \(\beta,\zeta\) sufficiently small we have \(M\le N^{m+o(1)}\) for some \(m<\eta/4\). For example choose \(a=\theta-\eta/4\), \(r_0=\theta-\eta/2\), and \(R=N^{r_0}\). Summing the conditional square bound over labels and unpinned primes \(T<q\le R\) eliminates \(o(\mathcal D V)\): its main term is \(O_C(\mathcal D V J/T)\), and its error is \(R\exp(O(n))=o(\mathcal D V)\) since \(r_0<a-m\).

For a label at height \(X_i=A_iN\), its image interval under \(F\mapsto V_i(F)\) is covered by \(O(1+A_iY/X_i^\theta)\) intervals of length comparable to \(X_i^\theta\). Throughout, \(R\) exceeds the required large-divisor cutoff by a fixed power of \(N\). The large-square exceptional count is therefore
\[
            O((X_i^{\theta-\eta}+A_iY X_i^{-\eta})\log X_i)
                                     =N^{-\Omega(1)}V .
\]
The map is injective, so this unconditional bound holds among the seeds in the progression too. Sum over labels; since \(\mathcal D=N^{-o(1)}\), the loss is again \(o(\mathcal D V)\). Some graph-sieved seeds therefore have no undesired squares. For every pair their GCD at pinned primes divides the genuine one, and at every other prime there is no new common factor. The bounded-lag selected edges are exact by construction. This proves the larger-block statement.

The comparison sequence can therefore introduce arbitrary individual isolated square witnesses even under stronger information about genuine GCDs. This is a limitation of that information alone; it is not a claim about the unperturbed seed \(F=N\).


For the logarithmic gain in the second version, take \(J=\lfloor\delta n^{2/3}(\log n)^{1/3}\rfloor\). The count of candidate owner primes excluded by all markers is still \(O(n^2\log n)\), and the bounded-lag and designated moduli still cost \(o(\log N)\). Now \(\mu=O_C(\delta^3 n)\) with \(\zeta\) fixed; the sum of the \(b_q\) is at most polynomial in \(n\). Choose consecutive truncation orders comparable to \(\kappa n\), with \(\kappa>0\) fixed sufficiently small that the absolute counting error \(\exp(O(\kappa n\log n))\), even after summing the square conditions up to \(R\), falls strictly below \(N^{a-m}\) by a fixed power. Then choose \(\delta\) much smaller, so that \(\mu^k/k!\ll \mathcal D\exp(-c\kappa n)\) for some fixed \(c>0\). The surviving density remains \(N^{-o(1)}\) since \(\mu=O(n)\). All the other losses stay \(o(\mathcal D V)\) by the same bounds.

## A proportional block without new common factors

The no-new-GCD conclusion in fact holds on \(0\le j\le\lfloor\delta n\rfloor\) for fixed sufficiently small \(\delta>0\), while still preserving exact GCDs at any fixed bounded lag and allowing independently prescribed new isolated squares.

The improvement comes from separating small and large primes in the first moment of the collision sieve. Write \(J=\lfloor\delta n\rfloor\). For the unpinned primes \(T<q\le n^2\), use the per-prime bound \(b_q\le |C|(J+1)\), not the total marker height. The prime reciprocal sum on \((T,n^2]\) is \(O(1)\), by Chebyshev and partial summation, since \(T=\zeta n\log n\). For \(q>n^2\), use \(\sum b_q\log q\le\log\mathcal B=O_C(J^3\log n)\). Thus
\[
 \mu\ \ll_C\ (J+1)\sum_{T<q\le n^2}\frac1q
          + \frac{J^3\log n}{n^2\log(n^2)}
        \ \ll_C\ (\delta+\delta^3)n+1 .
\]
The total number of forbidden residue classes \(\sum b_q\) remains polynomial in \(n\). Pick consecutive truncation orders comparable to \(\kappa n\) for fixed sufficiently small \(\kappa>0\), then choose \(\delta\) much smaller than \(\kappa\). The Bonferroni error \(\mu^k/k!\) is again \(o(\mathcal D)\), with \(\mathcal D\ge e^{-2\mu}=N^{-o(1)}\). The counting error per application, including the square-conditioned applications, is \(\exp(O(\kappa n\log n))\).

For a new designated prime at a given label, exclude the already pinned primes, previous designated primes, and only the markers *incident to that label*. The log-height sum of those markers is \(O_C(J^2\log n)\). The additional bounded-lag marker pinning has total log-height \(O_{C,K}(J\log n)\); small pinned primes lie below the designated band. Thus at most \(O_{C,K}(n^2)\) eligible-band primes are ruled out at each choice, and \(b>2\) still suffices. A chosen designated prime may divide a marker between two other labels, but its prescribed seed residue makes it a unit at both of those labels, so it introduces no common prime and does not need a graph event.

For this block the modulus and height bounds are \(M\le N^{m+o(1)}\), where \(m=\beta+2\zeta+O_{C,K,b,d_0}(\delta)\), and \(A_j\le N^{\delta+o(1)}\). Choose the positive parameters to satisfy
\[
             m+\delta<\eta,\qquad
                (1+\delta)(\theta-\eta)<r_0<a-m,\qquad a<\theta .
\]
Make \(\kappa\) small enough relative to the last strict counting margin that the accumulated CRT error over square conditions \(q\le R=N^{r_0}\) is \(o(\mathcal D V)\). This is compatible with \(\delta\ll\kappa\); for example first reserve a fixed margin by taking \(\beta,\zeta\) sufficiently small, then choose \(\kappa\), then shrink \(\delta\). For \(q>R\), the covering argument now gives the two normalized error terms \(N^{m+(1+\delta)(\theta-\eta)-a+o(1)}\) and \(N^{m+\delta-\eta+o(1)}\). They are still power-small, hence negligible relative to \(\mathcal D\). The remaining proof is unchanged. In particular the longer block has true GCD equality at the selected bounded-lag edges, and GCD divisibility by the genuine GCD at every pair.