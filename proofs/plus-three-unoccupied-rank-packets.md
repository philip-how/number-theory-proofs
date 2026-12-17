# Longer additive packets by avoiding occupied rank depths

*AI-assisted. All sieves in this note apply to actual prime divisors of \(2^n+3\). No full squarefree row is inferred.*

Every sufficiently long interval of positive exponents of length \(H\) contains an arithmetic progression of \(K\) indices whose values \(2^n+3\) are pairwise coprime, where
\[
 K\ge\left(\left(\frac{3}{4\log3}\right)^{1/3}-o(1)\right)
       (\log H)^{2/3}(\log\log H)^{1/3}.
\]
This improves the earlier [small-target-order packet](plus-three-growing-coprime-packets.md), which killed each short target order outright. It is enough here to prevent a **short period after changing the base**. The ordinary-square cutoff is retained and can be enlarged using a growing finite Chebotarev sieve.

## 1. An unoccupied exponent for each large prime

Fix \(K\). For primes \(q\le\sqrt K\), set \(e_q=\lceil\log_q(3^K+1)\rceil\), as before. For \(\sqrt K<q\le K\), let \(e_q\) be the least nonnegative integer absent from
\[
 \{\,v_q(\operatorname{ord}_p2)-1:\ 
     \operatorname{ord}_p(-3)=q,\ -3\in\langle 2\rangle\bmod p\,\}.
\]
All valuations in this set are at least one before subtracting 1. The set is finite because its primes divide \(3^q+1\). Occupation of the levels \(0,\ldots,e_q-1\) supplies distinct primes \(p_j>q^j\), \(1\le j\le e_q\), dividing that same integer. Thus
\[
 \frac{e_q(e_q+1)}{2}\log q \le \log(3^q+1).
\]
Let \(M=\prod_{q\le K}q^{e_q}\). Suppose \(p\) divides a row \(2^{My}+3\), and put \(T=\operatorname{ord}_p(2^M)\), \(u=\operatorname{ord}_p(-3)\). Then \(u\mid T\), and \(u=1\) is impossible. If \(T\le K\) and \(u\) has a prime factor \(q\le\sqrt K\), then \(p\le3^u+1\) and the chosen exponent at \(q\) kills the whole \(q\)-part of \(\operatorname{ord}_p2\) in \(T\). This is impossible. Otherwise \(u=q>\sqrt K\) is prime. Since \(q^2>K\) and \(u\mid T\le K\), one needs \(v_q(T)=1\), or \(v_q(\operatorname{ord}_p2)-1=e_q\). This is exactly the deleted level. Thus **every compatible prime has \(T>K\)**.

The small \(q\)'s cost \(O(K^{3/2}/\log K)\) in \(\log M\). The large \(q\)'s cost at most \((\sqrt{2\log3}+o(1))\sum_{q\le K}\sqrt{q\log q}\). Partial summation with the prime number theorem gives
\[
 \log M\le\left(\frac23\sqrt{2\log3}+o(1)\right)
             \frac{K^{3/2}}{\sqrt{\log K}}.
\]
Hence the stated \(K\) just below its leading constant makes \(KM\le H\). Every \(K\) consecutive multiples of \(M\) form a coprime packet: a common prime would force \(T\) to divide a nonzero multiplier difference of magnitude less than \(K\).

## 2. Ordinary-square incidences are still sparse

Use disjoint blocks of multipliers \(Kj+i\), \(J<j\le2J,\ 1\le i\le K\), with \(K,J\to\infty\). A compatible prime is \(p>K\), since \(K<T\le p-1\), so \(p\nmid M\). For an ordinary prime, the actual square-hit period in the multiplier is \(pT\). We claim
\[
 \sum_{\text{compatible }p}\frac1{pT}\ll\frac1{K\log K}.
\]
For \(p>K^2\) use \(T\ge u\) and the [rank-one order tail](plus-three-growing-coprime-packets.md). For \(p\le K^2\), \(T\) has no prime factor at most \(\sqrt K\) because the maximal exponents at those primes exceed \(\log_q(K^2)\). Write \(p=mT+1\), \(m\le K\). For \(Q<T\le2Q\) with \(Q\) dyadic in \([K/2,K^2]\), the two-linear-form upper sieve gives
\[
 \#\{T:\ T\text{ is }\sqrt K\text{-rough},\ mT+1\text{ prime}\}
 \ll \frac{m}{\varphi(m)}\frac{Q}{(\log K)^2},
\]
with the interval condition understood. Sieve both factors of \(T(mT+1)\) up to a small fixed power of \(K\). There are two forbidden residue classes except at primes dividing \(m\), where there is one. Odd \(m\) contributes no solution in this range, since \(T\) is odd. The upper-sieve remainder is uniform in \(m\) by the bound \(2^{\omega(d)}\) on residue counts. Weight by \(1/(mQ^2)\), use \(\sum_{m\le K}1/\varphi(m)\ll\log K\), and sum over \(Q\). This proves the claim.

The total periodic loss across all \(KJ\) consecutive multipliers is \(O(J/\log K)\). Each prime contributes at most one more endpoint term. Thus a positive proportion of the \(J\) blocks avoid all ordinary squares through \(cJ\log J\) for any \(c<1\). As before, this controls neither common Wieferich squares nor the larger ordinary ones.

## 3. An effective sieve for the endpoint loss

For \(Y\to\infty\) put \(z=\min(\sqrt K,\delta\log\log Y)\) with \(\delta>0\) a suitably small absolute constant. For each odd prime \(q\le z\), except at primes \(p\equiv1\bmod q^{e_q+1}\), the chosen \(M\) kills the entire \(q\)-primary part of \(\operatorname{ord}_p2\). Compatibility therefore requires \(q\nmid u\). In particular, if \(p\equiv1\bmod q\) it requires \(-3\) to be a \(q\)-th power modulo \(p\). The exceptional progressions altogether contain
\[
 O(zY\,3^{-K}/\log Y+z\sqrt Y)
\]
primes: use Brun–Titchmarsh when the modulus is at most \(\sqrt Y\), and the integer count otherwise, omitting moduli exceeding \(Y\).

In the compositum of the fields \(\mathbb Q(\zeta_q,(-3)^{1/q})\) for odd \(q\le z\), the necessary tests just described have joint Frobenius measure \(\prod_{2<q\le z}(1-1/q)\). Indeed the cyclotomic residues are independent by CRT. Over the compositum's cyclotomic base, each radical has degree \(q\): a nonnormal pure odd-prime-degree field cannot lie in an abelian field. These cyclic radical kernels are independent by their coprime orders. On the cyclotomic fiber \(p\equiv1\bmod q\) only \(1/q\) of the radical lifts pass, and the fiber itself has measure \(1/(q-1)\). Both the compositum's degree and log absolute discriminant are \(\exp(O(z))\), by the individual discriminants of the cyclotomic and radical polynomials and the compositum discriminant inequality. Thus \(\delta\) can be chosen so that [Thorner–Zaman, Theorem 1.1](https://arxiv.org/abs/1803.02823) applies uniformly, giving an upper bound by a constant times this measure times \(Y/\log Y\). A possible exceptional-zero term changes the upper bound by at most a constant factor. The exceptional progressions above are negligible in this bound.

Consequently the number of compatible primes at most \(Y\) is
\[
 \ll \frac{Y}{\log Y\,\log(2z)} .
\]
Instead of \(\pi(Y)\), use this bound for the endpoint loss in §2. In particular a positive proportion of blocks clear all ordinary prime squares through
\[
 c_0 J\log J\ \log\!\big(2+\min(\sqrt K,\log\log J)\big)
\]
for a sufficiently small absolute \(c_0>0\). This improvement is unconditional. It counts only compatibility in the subgroup generated by \(2^M\), and gives no corresponding exclusion of high square divisors on unrestricted exponents.

## 4. Longer packets if only the square-divisor supports must be disjoint

One can improve the construction further when shared primes of valuation one are allowed. Include \(\operatorname{lcm}(1,\ldots,K)\) in \(M\); equivalently, increase each small-prime exponent as needed and require \(e_q\ge1\) for the primes \(q>\sqrt K\). For those large \(q\), choose the first unoccupied \(e_q\ge1\) using only primes that actually support a square hit and are base-2 Wieferich, with \(u=q\). Such a prime satisfies \(p^2\mid3^q+1\): on a square hit the order of \(2^{My}\) modulo \(p^2\) equals its order modulo \(p\), since \(p\) is base-2 Wieferich. Primes at most \(K\) cannot divide the rows, because \(p-1\mid M\) implies \(2^M=1\bmod p\). Thus ordinary square periods exceed \(K\) even without any further order restriction. The small-prime exponent argument and the occupied-level argument still make every compatible nonordinary square period exceed \(K\).

The distinct prime witnesses now contribute their squares to \(3^q+1\), so the leading upper constant for \(\log M\) drops to \((2/3)\sqrt{\log3}\) in the scale \(K^{3/2}/\sqrt{\log K}\). This gives \(K\ge((3/(2\log3))^{1/3}-o(1))(\log H)^{2/3}(\log\log H)^{1/3}\) for pairwise disjoint **square-divisor support** in length \(H\). Using the stronger input from the [independently checked effective rational abc result](https://math.mit.edu/~drew/abc/), the logarithmic mass of repeated primes of \(3^q+1\) is \(O(q/\log_3 q)\), where \(\log_i\) is the \(i\)-fold iterated logarithm. Indeed apply the verified radical bound to \(1+3^q=3^q+1\); the log-height threshold is three exponentials in \(O(1/\eta)\) for relative saving \(\eta\), so take \(\eta\asymp1/\log_3 q\). Then the occupied-level bound gives
\[
 \log M\ll \frac{K^{3/2}}{\sqrt{\log K\,\log_3 K}},\qquad
 K\gg(\log H)^{2/3}(\log\log H)^{1/3}(\log_4 H)^{1/3}.
\]
The contribution \(O(K^{3/2}/\log K)\) of primes \(q\le\sqrt K\) is smaller. This last iterated-log improvement uses the checked abc result; the preceding disjoint-square-support result does not. Even disjoint square support permits one separate square witness in every row.
