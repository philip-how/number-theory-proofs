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


## Addendum: actual ordinary-square clearance in moving progressions

The first theorem also gives useful actual high-window information that is not automatic from a merely \(o(X/\log X)\) ambient exceptional bound. Keep the unscaled class. Choose
\[
 Cc\log2<\rho<\tau<1,\qquad G(X)=\exp((\log X)^\tau),
\]
so \(\log M=O((\log X)^\rho)\). On a proportion \(1-o(1)\) of the primes in the class, neither sign has an ordinary square owner with lifted period in
\[
  G(X)\le p\,\operatorname{ord}_p(2)\le X^{5/3}/G(X)
\]
or, with the stronger checked-ERH support count, in the same range with \(X^{16/9}/G(X)\) as upper endpoint. Here prime abundance in the moving class uses checked Dedekind ERH as above. The high-window support estimate for \(5/3\) does *not* use ERH, and the corresponding assertion for integer rows in the class is entirely unconditional.

Indeed for \(T=p\operatorname{ord}_p(2)\) in a dyadic interval \([U,2U)\), the number of actual tame-support primes is \(O(U^{3/5}/\log U)\) unconditionally by balancing the rank-two marker and trivial prime count (the elementary alternative after (3) in [the rank-two lifted-order proof](shifted-powers-rank-two-lifted-order-cutoffs.md)). With checked Dedekind ERH the [refined conditional endpoint](shifted-powers-rank-two-lifted-order-cutoffs.md#refined-conditional-endpoint-and-the-remaining-index-shape) gives \(O(U^{9/16}/\log U)\), specifically its final logarithmic improvement in the residual-index branch. In both cases the argument is uniform for the two signs by using the multiplicatively independent targets \(3\) and \(-3\). An ordinary candidate has at most one exponent residue modulo \(T\), hence \(O(X/U+1)\) hits. With \(\beta=3/5\) or \(9/16\), summing geometrically over \(G\le U\le X^{1/\beta}/G\) costs \(O(X/G^{\min(\beta,1-\beta)})\), ignoring favorable log factors. This is negligible even relative to \(X/(\varphi(M)\log X)\), since the larger exponent \(\tau\) dominates \(\rho\). This argument is applied only above the stated growing lower endpoint.

### Almost all the low-period band, except prime factors of the cover modulus

One may change the unscaled construction to also clear every ordinary square owner \(p\nmid M\) at lower periods \(T\le\sqrt X\) on the same proportion \(1-o(1)\) of rows. Reserve only second-stage slots \(i\ge\delta T\), for a sufficiently small fixed \(\delta>0\) selected from the strict collision margin; this subtracts at most \(\delta T\#\mathcal Q_T\) from the collision lower bound. Choose a primitive prime divisor in each retained slot \(\Phi_{2^i q}(a)\), by Bang–Zsigmondy (the indices exceed 6 at large \(T\)). Its order is exactly \(2^i q\), and the prime is at least \(2^{\delta T}q\). No change in the modulus order-of-magnitude is needed.

Write \(M=SR\), where \(S\) combines the anchor and all first-stage primes (\(n\equiv1\bmod S\)), and \(R\) is the product of the second-stage primes, coprime to \(S\). At a supporting ordinary \(p\nmid M\), put \(d=\operatorname{ord}_p(2)\) and \(d'=d/\gcd(d,S)\). If \((d,R)=1\), compatibility with the anchor implies \(u=\pm3/2\in\langle2^S\bmod p\rangle\), so \(\operatorname{ord}_p(u)\mid d'\). The relative cost of the one lifted exponent class is \(O(1/((p-1)\varphi(d')))\) by Brun–Titchmarsh: the intersected modulus is \(\le M\sqrt X\), and \(\varphi(M)/\varphi(\operatorname{lcm}(M,pd))\le1/((p-1)\varphi(d'))\). In a dyad \(P<p\le2P\), the primes with \(b_p=\operatorname{ord}_p(u)\le D\) divide a nonzero product of numerators \(\prod_{1\le i\le D}(u^i-1)\) of log size \(O(D^2)\). Thus their number is \(O(D^2/\log P)\). Splitting the dyadic order sum at \(D=\sqrt P\) gives
\[
  \sum_{p\asymp P}\frac1{(p-1)\varphi(d')}
  \ll \frac{\log\log(3P)}{\sqrt P\log P}
\]
for the compatible primes. This tends to zero in the tail above \(B\), uniformly even though \(S\) moves.

If \(q\mid d\) for a second-stage prime \(q\mid R\), discard all tame requirements: the relative cost is at most \(O(1/p)\) since \(p\nmid M\) and the wild \(p\)-coordinate is free. Then \(p\equiv1\bmod q\). Partial summation with Brun–Titchmarsh above \(q^2\), and elementary progression summation below \(q^2\), gives
\[
  \sum_{\substack{p\le X\\p\equiv1\bmod q}}\frac1p
  \ll \frac{1+\log q+\log\log(3X)}q .
\]
All \(O(T^2)\) second-stage primes satisfy \(q\gg T\,2^{\delta T}\), so the combined cost is \(o(1)\) (use monotonicity of \((\log q)/q\) at large \(q\) and \(T\asymp\log\log X\)). Small \(p\le B\) already clear exactly. This proves contiguous clearance up to the high cutoff for **all \(p\nmid M\)**. The odd primes \(p\mid M\) beyond \(B\) still need care: their wild coordinate can be fixed by the cover, and the above relative loss argument deliberately does not cover them. For integer rows the CRT counts give the same result without progression-prime input.

### Full ordinary window on a scaled companion cone

There is a way to remove the remaining cover-prime issue at the expense of scaling the companion family by a single common coefficient \(K_X\). Choose \(0<c<c_*/2\), let \(K_X\) be the least positive representative of the cover class modulo \(M\) from the main construction, and choose parameters with \(2Cc\log2<\rho<\tau<1\). Close the set of prime divisors of \(M\) under taking prime divisors of \(p-1\). Put
\[
           S^\#=\operatorname{lcm}_{p\text{ in this closure}}p(p-1).
\]
Then \(M\mid S^\#\) and \(\log S^\#\ll(\log M)^2=O((\log X)^\rho)\). For the bound, the sum of logs of the distinct child primes of \(p\) is at most \(\log(p-1)\), so each layer of all prime trees has total log mass bounded by the initial \(\log M\). Every odd child is at most \((p-1)/2\), so the number of layers is \(O(1+\log M)\). Counting even repeated nodes in different layers is harmless. The divisors of \(M\) are each products built from the anchor and selected first and second primes; no new prime outside the closure occurs in \(S^\#\).

Now take \(n\equiv1\bmod S^\#\). Since \(K_X n\equiv K_X\bmod M\), every \(1+K_X n a^j\) and \(K_X n+a^j\) is composite for the same \(2\le a\le A_X\) and \(j\ge1\), all heights, with \(K_X=X^{o(1)}\). In the ordinary-square sieve every \(p\mid S^\#\) is harmless since \(n\equiv1\bmod p(p-1)\). For \(p\nmid S^\#\) the relative small-period tail is exactly the compressed fixed-target estimate above, with \(S^\#\) as the anchor and no second-stage conflict factor. In particular the total small-period cost above \(B\) tends to zero. Use the high-window transfer starting already at \(G(X)<\sqrt X\). Thus on \(1-o(1)\) of the exponents in this single anchored progression neither \(2^n+3\) nor \(2^n-3\) has an ordinary square owner anywhere through
\[
         p\,\operatorname{ord}_p(2)\le X^{5/3}/G(X)
\]
unconditionally for **integer** exponents, and through \(X^{16/9}/G(X)\) with checked ERH. With checked ERH the same conclusions hold on a proportion \(1-o(1)\) of the primes in the progression. This is a scaled companion form \(p=1+K_X n a^j\), not the unscaled form of the main theorem. Even in the scaled setting no generic common-Wieferich square or ordinary owner above the cutoff is excluded.

### Stronger exact small-prime cleanup by reserving high slots

In the preceding unscaled low-period refinement, the second-stage primitive primes are at least \(xT\,2^{\delta T}\). Accordingly, replace the earlier \(B\asymp T^2\log T\) by \(B=\lfloor2^{\delta T}\rfloor\). No reserved prime is forbidden by the anchor at this size; only previously used covering primes must be avoided in the second-stage count. The lower bound on collision capacity, with \(i\ge\delta T\), is
\[
                 (x(1-\delta)-2x^2+o(1))T^2,
\]
while the earlier pool bound remains \((A/2)(1+3x)T\). For a given \(C=T/A>C_*\), the largest possible \(\delta\) in this estimate is
\[
 \delta_*(C)=1-\frac{2}{\sqrt C}-\frac{3}{2C},
 \qquad x=\frac1{2\sqrt C},
\]
obtained by minimizing \(2x+(1+3x)/(2Cx)\); it is strictly positive at \(C>C_*\). Select any \(\delta<\delta_*(C)\). The input modulus remains bounded by \(AT^2 2^T\log(2A)+O(B)\) in logarithmic height, since \(B\le2^T\). Thus, for \(A=\lfloor c\log\log X\rfloor\), every fixed
\[
                 0<b<1-2\sqrt{c\log2}-\tfrac32 c\log2
\]
is an admissible exact cleanup exponent \(p\le(\log X)^b\): take \(C\) just below \(1/(c\log2)\) and \(\delta\) just below \(\delta_*(C)\), giving \(b<\delta C c\log2\). The second-stage reciprocal-conflict bound remains valid and improves. The unconditional Linnik version gives infinitely many prime \(n\) with exactly the same displayed admissible pair \((c,b)\) at the \(n\)-scale, because \( \log\log n\le (C\log2+o(1))A\) and \(\log B=\delta T\log2+O(1)\). In particular this is exact small-square cleanup for both signs, regardless of whether the small primes are ordinary. The gap for the freely moving *unscaled* progression beyond this cleanup is only ordinary primes dividing \(M\), and generic common-Wieferich primes outside the exact small cleanup, as well as ordinary orders past the ambient high cutoff.
