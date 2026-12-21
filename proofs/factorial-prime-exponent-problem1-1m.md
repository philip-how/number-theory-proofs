# Finite classification of the factorial representation problem through one million

Problem 1 of [Bérczes–Dujella–Hajdu–Saradha–Tijdeman, *Products of factorials which are powers* (2019), p. 342](https://www.impan.pl/shop/en/publication/transaction/download/product/113136) asks, for a fixed integer \(n\), whether a representation with at most \(\ell+1\) factorial factors for sufficiently large prime \(\ell\) entails one for every prime \(\ell\). Their notation \(F_{\ell+1}^{(\ell)}\) allows multiplicities \(1,\ldots,\ell-1\) on distinct factorial arguments at least 2, with largest argument \(n\), and the product must be an \(\ell\)-th power.

**Finite theorem.** For \(2\le n\le1,000,000\), membership in \(F_{\ell+1}^{(\ell)}\) for arbitrarily large prime \(\ell\) implies membership for every prime \(\ell\). The integers in this range with that property are exactly the following 40:
\[
\begin{gathered}
4,6,8,9,10,16,24,25,32,36,64,81,120,128,216,256,512,576,720,\\
1024,1296,2048,4096,5040,7776,8192,13824,14400,16384,32768,\\
40320,46656,65536,131072,262144,279936,331776,362880,518400,524288.
\end{gathered}
\]
This is a finite exact theorem, proved below by a structural reduction and a reproducible [integer-arithmetic certificate](../checks/factorial-prime-exponent-problem1-1m.js). It does not settle the question at arbitrary \(n\), nor the fixed-shift squarefree question of Erdős #1102. The computation and reduction were checked independently within the AI research process; not human peer-reviewed.

## 1. The active suffix

Fix composite \(n\), and put \(p=\max\{q\le n:q\text{ prime}\}\). Bertrand's postulate gives \(p>n/2\). For \(\ell>n\) the known classification of total multiplicity \(\ell\) (Theorem 2.1 of Bérczes et al.) requires \(n\) to be an \(\ell\)-th power, which is impossible. Thus the assumed representation has exactly \(\ell+1\) factors counted with multiplicity. The \(p\)-valuation is the number of those factors whose arguments are at least \(p\), and must be exactly \(\ell\). Consequently the one remaining argument is some \(2\le a<p\).

Factor out \((p!)^\ell\); let \(u_k\) be the number of selected arguments at least \(k\), for \(p<k\le n\). The reduced product is
\[
 a!\prod_{k=p+1}^n k^{u_k},\qquad
 \ell\ge u_{p+1}\ge\cdots\ge u_n\ge1,\quad u_n<\ell.
\]
There is a nonempty suffix of length \(h\le n-p\) on which \(u_k<\ell\), with all previous counts equal to \(\ell\). On this suffix set \(v_k=\ell-u_k\), so \(1\le v_k\le\ell-1\), and the power condition is equivalent to
\[
 \prod_{k=n-h+1}^n k^{v_k}\equiv a!
 \quad\text{in }\mathbb Q_{>0}^{\times}/(\mathbb Q_{>0}^{\times})^\ell.
\]

We claim that necessarily
\[
 h<a,\qquad
 \operatorname{rad}\left(\prod_{k=n-h+1}^n k\right)=\operatorname{rad}(a!).
 \tag{1}
\]
If \(h\ge a\), the classical Sylvester–Schur theorem (see [Erdős, *On consecutive integers* (1955)](https://combinatorica.hu/~p_erdos/1955-04.pdf)) supplies a prime \(q>h\) dividing a label in the suffix, since all its labels exceed \(p>h\). It divides just one label and does not divide \(a!\). Its exponent in that label is positive and less than \(\ell\), so cannot cancel the nonzero \(v_k\bmod\ell\), a contradiction. Therefore \(h<a\). The same argument now excludes every \(q>a\) from the suffix. Conversely every prime \(q\le a\) has \(0<v_q(a!)<\ell\) and must divide the suffix. This proves (1), including cases \(h=1\).

## 2. Exact finite reduction

For a suffix satisfying (1), form its matrix \(A\) whose columns are the prime-valuation vectors of the consecutive labels, and let \(b\) be the valuation vector of \(a!\), indexed by the same primes. The congruences are \(Av\equiv b\pmod\ell\). If there are arbitrarily large primes allowing a representation, the same finite pair \((h,a)\) works on an infinite subsequence. Any integral left-kernel row \(wA=0\) then has \(wb\equiv0\pmod\ell\) for infinitely many primes, so \(wb=0\). The linear system \(Ax=b\) must be rationally consistent.

If \(A\) has full column rank, write \(x\) for its unique rational solution. Outside finitely many primes (those dividing a nonzero full minor and the denominators), reduction modulo \(\ell\) is legitimate and gives the unique possible residues of \(v\). In particular, every coordinate of \(x\) must be nonzero: a zero coordinate would force \(v_k=0\bmod\ell\) despite \(1\le v_k<\ell\). No claim that these rational coordinates are always positive or that full rank is automatic is needed.

To enumerate (1), maintain the union \(S\) of the prime factors of the suffix labels, with largest prime \(q_{\max}\). It is the set of all primes at most \(q_{\max}\) exactly when \(|S|=\pi(q_{\max})\). If so, the possible lower arguments are exactly
\[
 \max(q_{\max},h+1)\le a\le\min(p-1,q_{\rm next}-1)
\]
where \(q_{\rm next}\) is the next prime after \(q_{\max}\). A smallest-prime-factor sieve provides all factorizations and prime indices. Testing these finite ranges for every composite \(2\le n\le10^6\) gives 816 suffix ranges at 811 values of \(n\), and 2,220 individual \((n,h,a)\) tests. Exact rational Gaussian elimination verifies full column rank in every tested matrix; 43 systems have a rationally consistent solution with every coordinate nonzero. They involve exactly the 40 values listed above. The [certificate](../checks/factorial-prime-exponent-problem1-1m.js) checks the counts and verifies the sufficient patterns below. It has also been independently reproduced directly using the exact BigInt code.

## 3. Sufficiency for every prime exponent

All the listed integers except \(9,10,25,81\) have a consistent one-label suffix with \(a\ge2\). This means \(v(a!)=x\,v(n)\) for \(x>0\), where here \(v\) denotes the full prime-valuation vector. The gcd of the valuations of \(a!\) equals 1, by Bertrand's postulate. Writing \(v(n)=d\,v_0\) with primitive integral \(v_0\), it follows that \(n=(a!)^d\) for an integer \(d\ge1\). For a prime \(\ell\mid d\), \(n\) is an \(\ell\)-th power and the construction \(n!((n-1)!)^{\ell-1}\) suffices. Otherwise choose \(1\le r<\ell\) with \(dr+1\equiv0\pmod\ell\): then
\[
 (n!)^r((n-1)!)^{\ell-r}a!
\]
is an \(\ell\)-th power with \(\ell+1\) factors. The arguments are distinct because \(a<p\le n-1\), and the multiplicities are less than \(\ell\).

For \(n=9,25,81\), take respectively \(a=4,5,6\) and the rational suffix profile \(x=(1,1/2)\). Directly,
\[
 (n-1)\sqrt n=a!.
\]
For odd \(\ell\) use the complementary counts \(v_{n-1}=1,\ v_n=(\ell+1)/2\), with preceding \(u=\ell\); then \(u_{n-1}=\ell-1,\ u_n=(\ell-1)/2\). These are ordered and give a permissible representation. At \(\ell=2\) each \(n\) is a square. For \(n=10\), use \(a=6\) and the suffix \(8,9,10\), with \(x=(1,1,1)\), because \(8\cdot9\cdot10=6!\). Setting all three complementary counts to 1 works for every prime \(\ell\), including 2; specifically \((10!)^{\ell-1}7!6!\) is an \(\ell\)-th power. This verifies all exceptional cases and completes the finite theorem.
