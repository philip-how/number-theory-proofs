# Growing companion covers with arbitrary odd auxiliary moduli

*AI-assisted proof note, December 2026. This is a quantitative refinement of Filaseta–Groth–Luckner, not a claim that the fixed-base covering theorem is new. It leaves unrestricted ordinary and common-Wieferich square owners open.*

Put
\[
 C_*=\tfrac72+\sqrt{10},\qquad c_*=(C_*\log2)^{-1}>0.2165.
\]
For every fixed \(0<c<c_*\), let \(A_X=\lfloor c\log\log X\rfloor\). There is a fixed \(b_c>0\) such that, for all sufficiently large \(X\), one reduced residue class of modulus \(X^{o(1)}\) has the following properties throughout \(X<n\le2X\):

1. Neither \(1+n a^j\) nor \(n+a^j\) is prime for any \(2\le a\le A_X\), \(j\ge1\), with no upper height bound on the candidate prime.
2. No prime \(p\le b_c(\log\log X)^2\log\log\log X\) has \(p^2\mid 2^n+3\) or \(p^2\mid2^n-3\).

The independently checked Dedekind ERH gives \(X^{1-o(1)}\) primes \(n\) in this class. Thus the exclusions apply to all-height geometric companion families of actual prime-exponent divisors in both signs. Unconditionally, there are infinitely many prime \(n\) satisfying both assertions with \(A_X\) replaced by \(\lfloor c\log\log n\rfloor\) and a suitable constant \(b_c\) at the corresponding \(n\)-scale.

## 1. Collision capacity using composite as well as prime \(q\)

Use the first-stage construction in [Filaseta–Groth–Luckner, §3 and Lemma 2.2](https://arxiv.org/pdf/2305.09219). For each even \(a\le A\) and \(1\le i\le T\), choose a prime divisor of \(a^{2^{i-1}}+1\) and put \(n\equiv1\) there. This chosen odd prime has exact \(a\)-order \(2^i\), directly from \(a^{2^{i-1}}=-1\) modulo it. These congruences cover all \(j\not\equiv0\bmod2^T\) by the first nonzero binary digit of \(j\). Repetitions of a prime across different bases cause no conflict, since every congruence is \(n\equiv1\).

Put \(x=(\sqrt{10}-2)/6\), so \(3x<1\), and take *all odd integers*
\[
 \mathcal Q_T=\{q\text{ odd}:xT<q\le3xT\}.
\]
For each fixed even \(a\), \(q\in\mathcal Q_T\), and \(0\le i\le T\), select an odd prime dividing \(\Phi_{2^i q}(a)\). Such a prime exists: \(a\) is even so the cyclotomic value is odd, and when its index is \(>1\) each complex root \(\zeta\) satisfies \(|a-\zeta|>1\). Consequently the value has absolute value \(>1\). All slots for this one base \(a\) have distinct chosen primes. Indeed:

- Distinct \(q,q'\in\mathcal Q_T\) are odd and their ratio lies strictly between \(1/3\) and \(3\), so neither divides the other. Multiplying by a power of 2 cannot cancel an odd denominator. Thus the ratio of the larger of \(2^i q,2^{i'}q'\) to the smaller is never an integral prime power, and the two cyclotomic values are coprime by FGL Lemma 2.4.
- For the same \(q\) and distinct \(i,i'\), the cyclotomic resultant identity only allows a common factor of 2. Both values are odd.

The use of a composite \(q\) changes neither the congruence arithmetic of FGL Lemma 2.3 nor these gcd facts. The disjoint-slot proof is what permits a linear number of \(q\)'s instead of a prime-counting number of them.

Prescribe also \(n\equiv1\bmod M_0\), with
\[
 M_0=2\operatorname{lcm}_{5\le p\le B,\ p\ {\rm prime}}p(p-1).
\]
All first-stage congruences are compatible. In the second stage, work through the at most \(A/2\) even bases one at a time, avoiding the primes chosen in any first-stage block, in earlier second-stage blocks, and all primes \(p\le B\). At any stage the number of forbidden primes is at most
\[
       \frac A2(T+3xT)+\pi(B).
\]
If no available \(q\) supplied \(q\) fresh primes, each of its \(T+1\) slots would have at least \(T+2-q\) already forbidden. By distinctness for the current base, the forbidden pool would have at least
\[
  \sum_{q\in\mathcal Q_T}(T+2-q)
              =(x-2x^2+o(1))T^2
\]
elements. The integral uses density \(1/2\) of odd integers, not any primality estimate for \(q\). This contradicts the pool bound if
\[
 T=\lceil C A\rceil,\quad C>C_*=\frac{1+3x}{2x-4x^2},
 \qquad B=\lfloor\eta T^2\log T\rfloor
\]
and \(\eta>0\) is sufficiently small in terms of \(C-C_*\): by the prime number theorem, \(\pi(B)=(\eta/2+o(1))T^2\). The stated \(x\) minimizes this ratio for \(0<x<1/3\).

Given the fresh slots \(q_{1}',\ldots,q_{q}'\) at orders dividing \(2^{i_\ell}q\), impose
\[
          n\equiv-a^{-2^T\ell}\pmod{q_{\ell}'},\qquad 1\le\ell\le q .
\]
For every \(j\equiv0\bmod2^T\), one \(2^T\ell\) agrees with \(j\) modulo \(q\), hence modulo \(2^{i_\ell}q\); then the corresponding prime divides \(1+na^j\). The new primes are distinct from every prior relevant modulus prime: all prime factors of \(M_0\) lie at most \(B\). Together with the first stage this gives a single reduced CRT class. Odd \(a\) is automatic by parity. The additive cover uses the same primes: choose a positive \(t\) divisible by every \(p-1\) for covering primes \(p\) and larger than \(j\); apply the multiplicative cover to \(t-j\) and multiply by \(a^j\) at its covering prime \(p\), which necessarily does not divide \(a\). For rows \(n\) exceeding every covering prime, all the asserted divisibilities of positive candidates are compositeness certificates.

In the same progression \(2^n+3\equiv5\bmod p^2\) and \(2^n-3\equiv-1\bmod p^2\) for \(5\le p\le B\), by the anchor \(n\equiv1\bmod p(p-1)\). The primes 2 and 3 never divide either value.

## 2. Size of modulus, dense dyads, and unconditional occurrence

The first-stage primes have total log size \(O(A2^T\log(2A))\), by summing the geometric exponents over \(i\). There are \(O(AT)\) second-stage primes, and each divides \(\Phi_{2^i q}(a)\) with \(2^i q\le 2^T T\); its log size is \(O(2^T T\log(2A))\), for example from \(p\mid a^{2^i q}-1\). Finally \(\log M_0=O(B)\), since the lcm of the \(p(p-1)\) is bounded by \(\operatorname{lcm}(1,\ldots,\lfloor B\rfloor)^2\). The resulting modulus obeys
\[
                     \log M \ll AT^2 2^T\log(2A)+B .
\]
Choose \(C>C_*\) with \(C c\log2<1\). For \(A=A_X\) this gives \(\log M=o(\log X)\), and all covering primes tend to be much smaller than \(X\) (their maximum \(\le M\)). The independently checked Dedekind ERH for cyclotomic fields gives Dirichlet GRH and the ordinary GRH prime count on this reduced progression, with error \(O(\sqrt X\log^2(XM))\) and main term \(X^{1-o(1)}\). The scale \(B\) is at least \(b_c(\log\log X)^2\log\log\log X\) by reducing \(b_c\).

For the unconditional occurrence version let arbitrary \(A\to\infty\) and make the same cover. By Bertrand take an additional prime \(q>\max(B,\max\{\text{cover primes}\})\) and at most twice this maximum plus two; \(\log q=O(\log M+\log B)\). Require \(n\equiv1\bmod q\). Its modulus is coprime to \(M\), and any prime in the resulting class must exceed \(q\), since 1 is not prime. By Linnik there is such a prime \(n\ll(qM)^{L_0}\) with an absolute exponent \(L_0\). Hence
\[
               \log\log n\le C(\log2)A+O_C(\log A).
\]
In particular \(A\ge c\log\log n\) for sufficiently large \(A\), and \(B\gg_c(\log\log n)^2\log\log\log n\). The \(n\)'s are unbounded as \(q>B\to\infty\). This uses only classical unconditional tools.

## Optional subtraction companions for bases at least 3

For any even \(4\le a\le A\) one may additionally reserve a prime factor of \(a-1\) in the first stage and require \(n\equiv1\) at that prime, losing only \(O(A)\) in the forbidden-pool estimate. It divides both \(na^j-1\) and \(n-a^j\) for every \(j\). For odd \(a\) the two differences are even. Thus \(na^j-1\) is composite for all sufficiently large \(n\) in these progressions. The absolute difference \(|n-a^j|\) is divisible by the assigned prime (or is zero), and is composite if it exceeds that prime; it need not do so when \(a^j\) is close to \(n\). The subtracted forms for base 2 are not covered by this reservation.

These are actual all-height exclusions in structured companion families. The base ceiling grows twice-iterated logarithmically rather than at the prior triple-logarithmic scale. This note does not transfer an ambient density-one square theorem to the moving class \(M\) without a uniform error budget, does not assert ordinary clearance beyond the explicit small-prime anchor, and does not settle either fixed squarefree infinitude question.
