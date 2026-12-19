# Superlinear rank of auxiliary cofactors at actual factorial square divisors

*AI-assisted proof note; no abc is used.* Fix \(c\ne0\). Put \(F=n!\) and \(s=\operatorname{sgn}(c)\). Suppose \(p>n\) is prime and \(p^2\mid F+c\), with no exact-depth hypothesis. Write
\[
 Q=(F+c)/(|c|p^2),\qquad
 M_d=(d^2Q-s)/(p^2-d^2)
\]
for \(0<d<p\) with \(p^2-d^2\mid F\), as in the [automatic transform](factorial-automatic-transformed-cofactors.md).

Let \(1<\gamma\le\beta<3\) be fixed, with
\[
 \gamma>(17/30)\beta,\qquad \rho(\gamma)+\rho(\beta)>1,
 \tag{1}
\]
where \(\rho\) is the Dickman function. If \(n<p\le n^\beta\), put \(H=\lfloor\min(p/4,n^\gamma)\rfloor\).

**Theorem.** For either sign of \(c\) an explicit family below contains \(\gg_{\beta,\gamma,c}H\) transforms, all but \(O_{\beta,\gamma,c}(H\log\log n/\log n)\) of which have an odd-valuation prime above \(\max(n,2H)\) appearing in no other member of the family. In particular its parity rank is \(\gg_{\beta,\gamma,c}H\). Examples:
- Every fixed \(\beta<\sqrt e\) permits \(\gamma=\beta\), giving rank \(\gg_\beta p\) throughout the range.
- Take \((\beta,\gamma)=(2,4/3)\): rank \(\gg \min(p,n^{4/3})\) up to the quadratic scale.
- Take \((\beta,\gamma)=(2197/1000,249/200)\): rank \(\gg\min(p,n^{1.245})\) for every actual owner through \(n^{2.197}\).

These are conditional on the **existence of an actual owner** but not on a conjecture. They do not rule out that owner or prove squarefreeness.

## Divisors from unbalanced factorial intervals

Select integers \(U\in[H,2H)\) for which \(U\) and \(V=p-U\) have no prime factor exceeding \(y=n/2\). The smooth proportion among \(U\)'s is at least \(\rho(\gamma)-o(1)\) by the [bounded-ratio Dickman–de Bruijn estimate](https://doi.org/10.1016/0022-314X(86)90013-2), applied at both endpoints; if the endpoint is below \(y\), the proportion is one. For \(V\), the containing interval starts at \(x=p-2H\ge y\) and has length \(H\le x\). By (1) there exists \(\theta\in(17/30,1)\) with \(\theta\beta<\gamma\), so \(H\ge x^\theta\) for large \(n\), using either branch of the minimum in \(H\). [Younis, Theorem 1.1](https://arxiv.org/abs/2409.05761), gives smooth proportion at least \(\rho(\beta)-o(1)\), uniformly in \(p\). The number of simultaneous choices therefore exceeds \((\rho(\gamma)+\rho(\beta)-1-o(1))H\).

Set \(d=p-2U>0\) and \(A=p^2-d^2=4UV\). These \(d\)'s are distinct and less than \(p\), with \(\gcd(U,V)=1\), since their sum is the prime \(p\). Discard choices with \(q^2\mid V\) for some prime \(n/3<q\le n/2\). This deletes only \(O(n/\log n)=o(H)\), since the hypotheses (1) force \(\gamma<2\): if \(\gamma\ge2\), then \(\beta\ge\gamma\) makes the sum of the two densities at most \(2(1-\log 2)<1\). Thus each such prime's square can divide at most one \(V\), and none can divide \(U\) for large \(n\). For each prime \(\ell\le n/(C\log n)\), with fixed large \(C\), \(v_\ell(F)\) exceeds \(v_\ell(|c|A)\) by the polynomial bound on \(A\). At larger primes dividing \(UV\), \(\ell^3>p\) eventually since \(\beta<3\), so its valuation is at most two, and at most one for \(\ell>n/3\) after the discard. All these primes are at most \(n/2\). Hence \(F/(|c|A)\) is divisible by every prime at most \(n\). Positivity and integrality of \(M_d\) follow from the original transform identity, and
\[
 p^2M_d=d^2F/(|c|A)-s
\]
shows \(M_d\) has no prime factor at most \(n\).

For the last displayed example, use \(\rho(u)=1-\log u\) for \(1\le u\le2\) and
\[
 \rho(b)=1-\log b+\int_2^b\frac{\log(t-1)}{t}\,dt
 \ \ge\ 1-\log b+\frac{(b-2)^2}{2b(b-1)}
 \qquad(2\le b\le3).
\]
The lower bound for \(\rho(2.197)-\log(1.245)\) exceeds \(0.0011\), and \(1.245>17(2.197)/30\), so (1) holds with strict margins.

## Few small parity kernels at a fixed row

Write \(-sM_d=D w^2\) with signed squarefree \(D\). We have \(p^2(-sM_d)\equiv1\) at every prime at most \(n\). Therefore its primitive quadratic character \(\chi_D\) has \(\chi_D(q)=1\) at all odd primes \(q\le n\). For any fixed \(J>0\), there are at most \((\log n)^{O_J(1)}\) possible such \(D\)'s with \(0<|D|\le n^J\). To see this, take a fixed integer \(k>2J\) and let \(a_m\) indicate products of \(k\) distinct primes in \((n/2,n]\). The support has \(S\gg_k n^k/(\log n)^k\) elements by the prime number theorem and unique factorization; each satisfies \(\chi_D(m)=1\). Their lengths are at most \(n^k\) and the primitive conductors at most \(4n^J\). The [ordinary multiplicative large sieve](https://doi.org/10.1112/S0025579300004708) bounds the sum of their squared character sums by \(O((n^k+16n^{2J})S)\). Each possible nonprincipal character contributes \(S^2\), and distinct signed squarefree parts give distinct primitive quadratic characters. Add one for the principal class.

For a fixed \(D\), the [factorial squareclass repetition bound](factorial-two-sign-cofactor-rank.md) gives \(O_{\beta,c}(\log n)\) choices on this row, using the positive squareclass \(|D|\) and \(p\le n^\beta\). In particular the number of selected transforms with positive squarefree part at most \(n^J\), including squares, is \((\log n)^{O_J(1)}=o_J(H)\). The argument also gives a useful quantitative floor. Take \(k=\lfloor \log n/(4\log\log n)\rfloor\) and replace \(n^J\) by \(W=n^{(k-1)/2}\), so \((4W)^2\le n^k\) for large \(n\). If \(P\) is the number of primes in \((n/2,n]\), then \(S=\binom{P}{k}\ge(P/k)^k\). Consequently \(n^k/S\le(Ck\log n)^k=n^{1/2+o(1)}\). The repetition bound still costs \(O_{\beta,c}(\log n)\) per class: it is uniform even in large squarefree parts. It follows that only \(n^{1/2+o(1)}\) of the labels have kernels at most \(W\), with \(\log W=(1/8+o(1))(\log n)^2/\log\log n\).

## Almost every selected transform has a private prime

If a prime \(q>n\) divides \(M_d\), then \(d^2Q\equiv s\bmod q\), so at most two \(U\)-residues modulo \(q\) can be eligible. Thus the total log mass, summed over transforms, of odd-valuation primes \(n<q\le2H\) is at most
\[
 2H\sum_{n<q\le2H}\frac{\log q}{q}
       +O\!\left(\sum_{n<q\le2H}\log q\right)=O_{\gamma}(H\log n).
\]
These sums are empty if \(2H\le n\).

For \(q>\max(2H,n)\), the same condition shows that \(q\) can occur in at most two transforms, since each \(U\)-residue occurs at most once in the interval. If \(q\) is shared by \(d\ne e\), it divides \(d+e=2(p-U-U')\): it cannot divide \(d-e\), whose absolute value is below \(2H\). There are \(O(H)\) possible sums \(U+U'\), and \(0<p-U-U'\le p\). Since \(H^2>p\) for large \(n\) (using \(2\gamma>\beta\) on the capped branch and \(H\asymp p\) otherwise), at most one prime \(>2H\) can divide \(p-U-U'\) for each sum. The total log weight of shared high primes, summed over the rows, is therefore also \(O_\beta(H\log n)\).

A transform without a private parity prime above the cutoff has all its odd-valuation weight in these two budgets. Those with squarefree part \(>W\) each cost at least \(\log W\), so there are at most \(O_{\beta,\gamma}(H\log\log n/\log n)\) of them. The remaining kernels occur on \(n^{1/2+o(1)}\) labels from the previous section, a smaller order since \(H\gg n\). This proves the exceptional count, uniformly in \(p\). A private parity coordinate proves linear independence of each of the surviving rows.


In fact, after deleting the same order of exceptions, at least \(\tfrac12\log W\) of each remaining row's parity log weight is private and above \(\max(n,2H)\): for any nonsmall row where this fails, the low and shared budgets absorb at least \(\tfrac12\log W\). One can raise the prime cutoff too. For \(2H\le T\le n^C\) with fixed \(C\), the log weight of parity primes up to \(T\), summed over rows, is \(O_C(H\log n+T)\) by the same count of at most \(2(H/q+1)\) incidences. The shared high-prime budget is unchanged. Thus outside
\[
 n^{1/2+o(1)}+O_C\!\left(\frac{H\log n+T}{\log W}\right)
\]
labels, a parity log weight of at least \(\tfrac12\log W\) is private and supported above \(\max(n,T)\). For example \(T=H(\log n)^2/(\log\log n)^2\) gives \(O(H/\log\log n)\) exceptions.
