# Universal cofactor families at actual shifted-factorial square divisors

*AI-assisted proof note.* The main bound below is abc-free. A separate stronger range uses a checked abc input. The construction works for any actual owner in its stated range without requiring a factorial divisor of the form \(p^2-d^2\).

Fix \(c\ne0\), \(F=n!\), \(s=\operatorname{sgn}(c)\), and suppose \(p>n\) is prime and \(p^2\mid F+c\). Put \(Q=(F+c)/(|c|p^2)\). For every \(1\le a\le n\) define
\[
 d_a=p-a,\qquad k_a=2p-a,\qquad
 M_a=\frac{d_a^2Q-s}{a}.
 \tag{1}
\]
These are positive integers for sufficiently large \(n\) in the ranges below: \(|c|a\mid F\) for fixed \(c\), and \(p^2Q\equiv s\bmod a\) with \(d_a\equiv p\bmod a\) shows integrality. The identities are
\[
 p^2M_a=Y_a-s k_a,\qquad
 Y_a=d_a^2 F/(|c|a),\qquad
 a k_a=p^2-d_a^2.
 \tag{2}
\]

**ABC-free bound.** If \(\log p=o((\log n)^2/\log\log n)\), then \(n-o(n)\) of these transforms have an odd-valuation prime above \(n\) private to that transform in the entire family. In particular, uniformly for any fixed \(B>1\) and \(n<p\le n^B\), the rank is at least \(n-O_{B,c}(n\log\log n/\log n)\) in coordinates above \(n\).

**Checked-abc bound.** Using the separately cited checked abc statement, the same family has \(n-O_c(n/\log\log\log n)\) private-prime rows for every actual \(p>n\), without an upper bound on \(p\) or a restriction on the admissible offsets. The transform does not imply that an actual owner exists or that it is impossible. These linear-rank statements complement the [abc-free superlinear rank](factorial-superlinear-cofactor-rank.md) for selected offsets in a more limited prime range.

## Signed squareclasses with moving centers

For any prime \(\ell\le n\) not dividing \(|c|a k_a\), equation (2) makes \(M_a\) an \(\ell\)-adic unit. Thus the total small-prime parity weight of a row is at most \(\log(|c|a k_a)\), without deleting any label.

Write \(-s k_a M_a=D z_a^2\) with \(D\) signed squarefree and \(z_a>0\), and \(x_a=p z_a\). By (2),
\[
 D (x_a/k_a)^2 = 1-s\, \frac{d_a^2F}{|c|a k_a}.
 \tag{3}
\]
For each fixed \(D\) the number of labels is \(O_c(\log n)\) uniformly when \(\log p=o(n)\). Here is the precise modification of the [factorial sign-vector bound](factorial-two-sign-cofactor-rank.md). Give \(\ell\le n\) weight \(w_\ell=v_\ell(F)\log\ell\). Define the depth for row \(a\) as \(v_\ell(F)-v_\ell(|c|a k_a)\). At positive depth, \(D\) and \(x_a/k_a\) are \(\ell\)-adic units: (3) makes the left-hand side a unit, so the valuation of \(D\), which is zero or one, must be zero. Use signs of the local unit roots relative to a maximal-depth row modulo \(\ell\), or modulo \(4\) at \(2\) when depth is at least three. At other coordinates a sign can be arbitrary. Orient the roots to agree at \(2\) by negating \(x_a\) where needed. All depths there exceed three for large \(n\).

For agreeing signs at an odd prime, the minimum common depth divides \(x_a/k_a-x_b/k_b\) in the local valuation sense; for disagreeing signs use the sum. This follows from their two squares being equal to that precision and the other sum or difference being a unit. At \(2\) the other factor has valuation one instead. Clearing denominators gives the integers \(k_bx_a\pm k_ax_b\). They are nonzero for \(a\ne b\): equality of absolute normalized roots in (3) would force equality of \(d_a^2/(p^2-d_a^2)\), which is strictly increasing in \(d_a>0\). Both integers have magnitude \(\ll_c \sqrt F\,p^{5/2}\) by (3). The total valuation-weight loss per pair when lowering to their minimum depths is at most \(\log(|c|a k_a b k_b)+\log 2=O_c(\log p)\). Hence the total agreeing and disagreeing weights are each at most \(\frac12\log F+O_c(\log p)\). The sign vectors with coordinates weighted by \(\sqrt{w_\ell}\) therefore have off-diagonal inner products \(O_c(\log p)\), and the common coordinate \(2\) has squared weight \(\sim n\log2\). The squared norm of the sum of \(m\) vectors is at least \(m^2v_2(F)\log2\) and at most \(m\log F+O_c(m^2\log p)\). Since \(\log p=o(n)\), this gives the claimed count per class.

## Sieve and the private-prime budget

For primes \(q\in(n/2,n]\) not dividing \(|c|a k_a\), (3) implies \(\chi_D(q)=1\), where \(\chi_D\) is the primitive quadratic character associated to \(D\). A label therefore misses at most \(O(\log p/\log n)\) primes in this interval. Take \(j=\lfloor \log n/(4\log\log n)\rfloor\), \(W=n^{(j-1)/2}\), and let the test sequence indicate products of \(j\) distinct primes in \((n/2,n]\). If there are \(P\) such primes, the sequence has support \(S=\binom Pj\ge(P/j)^j\). For any realized \(D\), the fraction of test products containing one of its representative label's missed primes is \(O(j\log p/(P\log n))=o(1)\) in the stated abc-free range. The character sum is at least \((1-o(1))S\); the bad products contribute at worst minus one apiece. The [ordinary multiplicative large sieve](https://doi.org/10.1112/S0025579300004708) at length \(n^j\) and conductor cap \(4W\) therefore permits only \(O(n^j/S)=n^{1/2+o(1)}\) signed squareclasses \(|D|\le W\), including the possible principal class. By the repetition bound this is also \(n^{1/2+o(1)}\) labels. Other labels satisfy \(\log\operatorname{sf}(M_a)\ge\log W-\log k_a\), since the signed kernel of \(-s k_a M_a\) differs from its absolute kernel only at primes dividing \(k_a\).

For \(a\ne b\) the common-divisor relation from (1) is
\[
 \gcd(M_a,M_b)\mid d_a^2-d_b^2=(b-a)(2p-a-b),
\]
as \(Q\) is coprime to every \(M_a\). Thus a shared prime \(q>n\) divides \(2p-a-b>0\). There are \(O(n)\) possible sums \(a+b\), each giving distinct prime divisors of total log weight at most \(\log(2p)\). Also \(q\mid M_a\) implies \(d_a^2 Q\equiv s\bmod q\), so each \(q>n\) has at most two labels in \(1\le a\le n\). Counting incidences, the total log weight of shared primes above \(n\) is \(O(n\log p)\). At primes at most \(n\), a row's parity log weight is bounded by \(\log(|c|a k_a)\), giving the same total bound. Hence, outside the small kernels already counted, the number of rows lacking a private high parity prime is
\[
 O_c\big(n\log p/(\log W-\log(2p))\big).
\]
This proves the two abc-free conclusions  For \(\log p=O_B(\log n)\), the same incidence bound at a larger cutoff \(T=n(\log n)^2/(\log\log n)^2\) adds only \(O(T+n\log T)\) to the low log budget, by summing at most \(2(n/q+1)\) incidences per prime \(n<q\le T\). Thus \(n-O_{B,c}(n/\log\log n)\) labels then have a private prime above \(T\).

## Unrestricted owner scale using checked abc

Use only in this section the [checked effective abc statement and owner budget](factorial-owner-cofactor-independence-checked-abc.md). Put \(L=\log F\) and \(\ell_3(n)=\log\log\log n\). That budget gives \(\log p=O_c(L/\ell_3(n))\) for every actual owner. In (2), \(\log Y_a=L+O_c(L/\ell_3(n))\), and \(p^2M_a=Y_a-s k_a\) has the same log size. The common gcd of the additive triple from \(Y_a,s k_a,p^2M_a\) is at most \(k_a\), so dividing by it leaves log height at least \(L/2\). Moreover
\[
 \log\operatorname{rad}(Y_a k_a)=O_c(n+\log p)=O_c(L/\ell_3(n)).
\]
The checked log radical bound, used as in the owner budget, yields \(\log\operatorname{rad}(p^2M_a)\ge L-O_c(L/\ell_3(n))\). Since \(\operatorname{rad}(m)^2\le m\operatorname{sf}(m)\) and \(\operatorname{sf}(p^2M_a)=\operatorname{sf}(M_a)\), every transform has squarefree log mass at least \(L-O_c(L/\ell_3(n))\). The same shared/low budget \(O(n\log p)\) gives \(O_c(n/\ell_3(n))\) failures. The same failure bound still holds with the private-prime cutoff raised to \(n^2\): the total log weight at primes \(n<q\le n^2\) is \(O(n\log n+n^2)\) by the same two-residue incidence estimate, which costs only \(O(n/\log n)\) more rows. This supplies the asserted unrestricted family, not a proof that a fixed shift is squarefree infinitely often.


In both ranges these private primes can also be required to avoid every \(k_b\), simultaneously, and to avoid \(Q\). The latter follows directly from (1). For the former, the log weight of all primes dividing some \(k_b\) is at most \(\sum_b\log k_b=O(n\log p)\); each such prime above \(n\) meets at most two \(M_a\)'s. Charging these additional incidences to the same budget changes only the implicit constants. In particular the corresponding signed parity vectors of \(-s k_a M_a\) also have private primes.


After at most \(O(n/\log n)\) further deletions, these signed quadratic characters take the value \(+1\) at **every** prime at most \(n\). Indeed (2) gives \(-s k_a M_a=(k_a/p)^2(1-sY_a/k_a)\). It suffices to have \(v_\ell(Y_a)>v_\ell(k_a)\) for odd \(\ell\), and \(v_2(Y_a)\ge v_2(k_a)+3\). For \(\ell\le\sqrt n\), factorial depth makes the required prime power of \(k_a\) for a failure exceed \(n\), uniformly over \(a\le n\). Since \(k_a\) ranges over one interval of \(n\) consecutive integers, discard at most one label per such prime. For \(\sqrt n<\ell\le n/3\), factorial depth gives \(v_\ell(Y_a)\ge2\), so discard \(\ell^2\mid k_a\), at most one label per prime. For \(n/3<\ell\le n\), discard labels where \(\ell\mid k_a\), at most four per prime, and discard \(a\)'s that are primes above \(n/2\), which guarantees \(v_\ell(Y_a)\ge1\) throughout this final range. All discarded sets together have the stated size. When the displayed valuations hold, the normalized unit is \(1\bmod\ell\) (or \(1\bmod8\) at \(2\)), which gives the signed quadratic character assertion. This additional condition preserves the rank bounds.
