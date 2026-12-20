# Squarefree patterns in exact-recurrence factorial comparison blocks

*AI-assisted proof note. These are comparison integers near factorials, not the factorial values or evidence that any actual fixed shift has infinitely many squarefree rows.*

Fix a finite menu \(C\) of nonzero squarefree signed integers, a depth bound \(D\ge2\), and a band exponent \(b>2\). For some fixed \(\varepsilon,\delta,\zeta,\beta>0\), for every sufficiently large \(n\) one can prescribe **independently** at each label \((j,c)\), \(0\le j\le\lfloor\delta n\rfloor,\ c\in C\), either full squarefreeness or exactly one repeated prime of prescribed depth in \([2,D]\). There is one integer
\[
           n!<F\le n!+(n!)^{1/5-\varepsilon}
\]
that realizes all these statuses for the values \(A_j F+c\), where \(A_j=(n+j)!/n!\). The repeated primes can all be distinct, in \((n^b,2n^b]\), and the value at every other label is a unit modulo each designated prime. At the same time:

* The unshifted block \(A_jF\) has the exact consecutive factorial recurrence.
* For every prime \(q\le\zeta n\log n\), the entire block agrees with the factorial block modulo \(q\). For \(q\le n\) the block agrees modulo \(q^2\), and for \(q\le n^\beta\) the block has exactly the factorial valuations.
* The weight of valuation-one primes in each shifted comparison differs from its full logarithmic size by at most \(D\log(2n^b)\); it is the full size on the squarefree labels.

The earlier [single-row construction](factorial-neighborhood-universal-square-patterns.md) changes the seed separately at each row. Here a single seed serves a block of linear length, so the recurrence holds between every pair of adjacent rows in the block.

## Imposing the selected squares, and preserving genuine first digits

Write \(N=n!\), \(J=\lfloor\delta n\rfloor\), and \(T=\zeta n\log n\). Assume \(|C|\delta<1/2\). For each designated bad label \((i,c)\) choose a distinct prime \(p\in(n^b,2n^b]\), excluding those dividing any of the nonzero integers
\[
       A_jc-A_i c' \qquad ((j,c')\ne(i,c)).
\]
These integers are nonzero: at equal rows the shifts differ; at unequal rows the ratio of the larger \(A\) to the smaller is at least \(n+1\), greater than all absolute shift ratios. The logarithm of each integer is \(O_C(n\log n)\). Summing over the \(O_C(n)\) other labels bounds the number of excluded band primes by \(O_C(n^2)\); the prime number theorem gives \(\gg_b n^b/\log n\) primes in the band, so greedy distinct choices exist. All \(A_j\) are \(p\)-units. Use the unique seed class modulo \(p^{d+1}\) giving \(A_i F+c\equiv p^d\bmod p^{d+1}\). At every other label the shift is a \(p\)-unit, by the excluded-prime condition.

At all primes \(q\le n\) require \(F\equiv N\bmod q^2\). This avoids squares at every label for sufficiently large \(n\): for any prime divisor of a fixed \(c\), all \((n+j)!\) vanish modulo \(q^2\) eventually and \(v_q(c)=1\); otherwise \(q\mid(n+j)!\) but \(q\nmid c\). At \(q\le n^\beta\) strengthen this to agreement modulo \(q^{\max(2,v_q(N)+1)}\) to retain the exact valuations.

For each prime \(n<q\le T\), first impose \(F\equiv N\bmod q\). Among the \(q\) lifts modulo \(q^2\), each label excludes at most one. If \(q\nmid A_j\), this follows by inverting \(A_j\) modulo \(q^2\); if \(q\mid A_j\) then \(q\nmid c\) and there is no forbidden lift. There are fewer than \(q\) labels. Independently at each \(q\) take one remaining lift. Thus the construction preserves genuine first digits at all these primes, not arbitrarily assigned first digits.

Combine the chosen classes by CRT. Its modulus \(M\) satisfies
\[
 \log M\le (m+o(1))\log N,\qquad
 m=\beta+2\zeta+(D+1)b|C|\delta .
\]
The \(2\zeta\) term bounds the cost of the square moduli through \(T\) by the prime number theorem. For the deeper small prime constraints, the upper bound \(v_q(N)\le n/(q-1)\) and \(\sum_{q\le z}\log q/(q-1)=\log z+O(1)\) give the term \(\beta\). The designated primes use at most \(|C|(J+1)\) moduli of size at most \((2n^b)^{D+1}\).

## Excluding every other large square

For fixed sufficiently small \(\eta>0\), put \(\theta=1/5-\eta\). In the proof of [Pandey, *Squarefree numbers in short intervals*, §2.1](https://arxiv.org/pdf/2401.13981), the estimate (6), summed over dyadic divisor sizes, gives the following bound: in an interval of length \(\asymp X^\theta\) at \(X\), the number of integers divisible by some \(d^2\) with \(d\ge C_0 X^{\theta-\eta}\) is \(O(X^{\theta-\eta}\log X)\), with a fixed sufficiently large \(C_0\). Indeed, the lower divisor cutoff is \(H/U\), for \(U=X^\eta\), and each such divisor contributes only \(O(1)\) multiples. We use this large-divisor count, not an asymptotic in an arithmetic progression.

Choose \(a<\theta\) and the positive constants \(\beta,\zeta,\delta\) small enough that
\[
 m+\delta<\eta,\qquad m+(1+\delta)(\theta-\eta)<a .
\]
These are possible for every \(a>\theta-\eta\). Put \(Y=N^a\), choose \(r\) strictly between \((1+\delta)(\theta-\eta)\) and \(a-m\), and put \(R=N^r\). Search for \(F\) in \([N+Y/2,N+Y]\) in the specified class; there are \(Y/(2M)+O(1)\) candidates.

For an unpinned prime \(T<q\le R\), each label has at most one bad residue modulo \(q^2\). Since \(q\nmid M\), its share of candidates is \(O(q^{-2}+M/Y)\). The union over \(O_C(n)\) labels and these primes eliminates proportion \(O_C(n/T+nRM/Y)=o(1)\). The designated primes are not included here.

Now fix a label and set \(X=A_j N\), with \(A_j\le N^{\delta+o(1)}\). Its values lie at height \(\asymp X\) in an interval of length \(O(A_jY)\). Cover it by \(O(1+A_jY/X^\theta)\) intervals of length comparable to \(X^\theta\), extending the last interval if necessary. Throughout the cover \(R\ge C_0 X^{\theta-\eta}\) for sufficiently large \(n\), by the strict choice of \(r\). The number of integers in the image interval with any square divisor \(q^2\), \(q>R\), is therefore
\[
     O\big((X^{\theta-\eta}+A_jY X^{-\eta})\log X\big).
\]
Since \(F\mapsto A_jF+c\) is injective, dividing this bound by the candidate count bounds the proportion eliminated at the label by
\[
      O\big((M X^{\theta-\eta}/Y + M A_j X^{-\eta})\log X\big)=N^{-\Omega(1)}.
\]
Both strict parameter inequalities were chosen for these terms. Summing over the labels still gives \(o(1)\). In fact, \(1-o(1)\) of the seed candidates in the pinned class have exactly the required patterns. Each bad label has just its designated repeated prime, so its simple-prime weight is exactly \(\log(A_jF+c)-d\log p\).

## Preserving actual shared prime divisors

For any fixed \(K\), the same conclusion can preserve the radical of the **actual** pairwise gcd at every pair of labels with row gap at most \(K\). By reducing \(\delta\) if necessary the block still has proportional length. Alternatively, a block of length \(\lfloor\delta n^{1/3}\rfloor+1\) can preserve the true pairwise gcd radicals for **every** pair of distinct labels in the block.

For \(i\le j\) set \(R_{ij}=A_j/A_i\). The common prime divisors of \(A_iF+c\) and \(A_jF+c'\) must divide the nonzero marker \(R_{ij}c-c'\); this holds for every seed, including \(N\). Nonvanishing for distinct labels follows from the same large-ratio argument used above. For a selected pair pin \(F\equiv N\bmod q\) at every prime divisor \(q\) of its marker. Then the two shifted residues agree with the real ones at every possible common prime, which gives equality of gcd radicals in both directions. For these additional primes \(q>n\), choose their second lifts to avoid all squares by the same fewer-than-\(q\) roots argument, and exclude them from the separately designated owner primes. The primes \(\le n\) were already pinned more deeply.

Writing \(B\) for the product of the absolute markers over selected pairs, the new log-modulus cost is at most \(2\log B\). This pinning excludes at most \(O(\log B/\log n)\) further candidate owner primes in the polynomial band. At lag \(h\), the log size of a marker is at most \(h\log(n+J)+O_C(1)\). For \(J=\lfloor\delta n\rfloor\) and fixed \(K\), the new exponent in the modulus budget is at most \(|C|^2\delta K(K+1)+o(1)\). For all pairs when \(J=\lfloor\delta n^{1/3}\rfloor\), use
\[
     \sum_{h=1}^J (J+1-h)h=\frac{J(J+1)(J+2)}6:
\]
the extra exponent is at most \(|C|^2\delta^3/3+o(1)\). In the second case the factorial-ratio and designated-owner exponents tend to zero. In either case the strict sieve inequalities still hold by choosing the positive block constant small enough. In particular \(\log B=O(\log N)\), which does not impede greedy owner selection in the wider band.

Every pairwise gcd in the comparison is squarefree because each designated prime is a unit at all other labels and every other prime has valuation at most one. Thus wherever the actual pairwise gcd was squarefree, the exact gcd, not just its radical, is preserved. Examples include all same-row and all adjacent-row pairs for sufficiently large \(n\); outside the small primes the adjacent marker has size \(O_C(n)\), less than any eligible prime square. The same holds at gap two when \(c\mid c'\): any shared prime \(q>n\) is prime to \(c\), exceeds the later row, and \(q^2>|R_{ij}-c'/c|\) for sufficiently large \(n\).

## Scope

The block can have all shifted values squarefree or every label assigned an exact repeated prime even when its first digits, low-prime valuations, recurrence, and near-full simple-prime mass agree with or resemble those of the true factorial problem. This shows that those constraints alone do not determine squarefree behavior over a growing finite block. The argument does not choose the prescribed pattern for \(F=N\). A positive sequence satisfying the factorial recurrence throughout a whole tail and having ratio to \(n!\) tending to one is exactly factorial on that tail; the construction works with separate seeds, not a single global recurrence.
