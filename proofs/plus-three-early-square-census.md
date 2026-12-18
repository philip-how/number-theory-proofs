# A reproducible early square-witness census for \(2^n+3\)

*AI-assisted computational note. This is a finite census with \(n<p\), not an asymptotic or a squarefreeness theorem.*

Among the 50,847,532 primes \(5\le p\le1{,}000{,}000{,}001\), there is exactly one pair satisfying \(1\le n<p\) and \(p^2\mid2^n+3\): \((p,n)=(937,395)\). The only base-2 Wieferich primes in this range are 1093 and 3511. Their base-3 Fermat quotients are 312 and 7 respectively, so neither admits a square witness. The primes 2 and 3 never divide \(2^n+3\) for \(n\ge1\).

Let \(q_p(a)=(a^{p-1}-1)/p\bmod p\). At an ordinary prime, any square hit has \(n q_p(2)=q_p(3)\bmod p\), so there is exactly one candidate residue \(h\bmod p\). In the early range the only candidate is its representative \(1\le h<p\) (or none if it is zero). The first-level test \(2^h\equiv-3\bmod p\) is sufficient at this \(h\): the unit \(2^h/(-3)\equiv1+pu\bmod p^2\) has Fermat quotient \(-u=0\bmod p\) by the chosen slope, forcing \(u=0\). For a base-2 Wieferich prime a square witness requires \(q_p(3)=0\), which also was tested.

Run the [standalone Node source](../code/plus-three-early-census.js):
\[
 \texttt{node code/plus-three-early-census.js 3 1000000001}.
\]
The sieve is segmented and evaluates Fermat quotients in base-\(p\) digits. Its ordinary integer modular arithmetic is exact for \(p<2^{30}\), even when a full product would exceed JavaScript's exact integer range: the rounded estimates for \(ab/p\), \(0\le a,b<p\), are less than 1 away from the true value, so the estimated floor quotient differs by at most one. Subtract the low words of \(ab\) and the estimated quotient times \(p\); the true difference is in \((-p,2p)\subset(-2^{31},2^{31})\) and is recovered by its signed low word. A single correction by \(p\) therefore gives the exact remainder and, where needed, the exact quotient. The code also independently checks BigInt exponentiation on sample primes and on every reported ordinary hit. At the cap the early test is a finite enumeration of all primes, not a statistical approximation.
