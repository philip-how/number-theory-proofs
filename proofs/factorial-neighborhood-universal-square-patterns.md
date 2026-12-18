# Arbitrary squarefree patterns in a small factorial neighborhood

*AI-assisted proof note. These are statements about perturbed sequences and local probability, not claims about the squarefree behavior of unperturbed factorials.*

There is an absolute \(\eta>0\) with the following property. Let \(K_n=\max(2,\lfloor(\eta/20)\log n\rfloor)\) and \(L_n=\lfloor\eta n/200\rfloor\). Prescribe, arbitrarily and simultaneously for every \(n\), whether \(b_n+c\) shall be squarefree for each squarefree \(c\) with \(0<|c|\le L_n\). Then a single increasing sequence of positive integers \(b_n\) realizes all the prescriptions for sufficiently large \(n\), with
\[
         n!\le b_n\le n!+(n!)^{1/5},\qquad
         b_n\equiv n!\pmod{p^{K_n}}\quad(p\le n).
\]
Nonsquarefree fixed shifts are eventually nonsquarefree in every such model. Both extreme prescriptions on squarefree shifts still admit the same translated finite-window theorem. Thus polynomially many bits of squarefree status are independent of those exact factorial congruences, even at this additive scale. Here and below a negative integer is squarefree if its absolute value is squarefree.

## Proof

Write \(T=n!\), \(H=T^{1/5}\), and \(R=T^{1/5-\eta/2}\). For each designated nonsquarefree shift \(c\), use a distinct prime \(q_c\in(n^2,2n^2]\); there are more than enough by the prime number theorem. Add \(b\equiv-c\bmod q_c^2\) to the factorial congruences. No added prime square can affect a different shift \(c'\), because \(0<|c'-c|\le2L_n<q_c^2\). By the prime number theorem the resulting progression modulus \(M'\) satisfies
\[
       \log M'\le (.09\eta+o(1))\log T.
\]
The terms \(.05\eta\) and \(.04\eta\) account for the small-prime precision and the at most \(2L_n\) witnesses, respectively. There are \(H/M'+O(1)\) candidates in the interval.

Consider a squarefree shift \(c\) designated good. For \(p\le n/2\), \(p^2\mid n!\), so \(p^2\nmid b+c\). For \(n/2<p\le n\), \(p\mid n!\) and \(0<|c|<p\), so \(p\nmid b+c\). For \(n<p\le R\) outside the added primes, the relative cost of banning each square is \(p^{-2}+O(M'/H)\) by CRT. Over all these primes and shifts the total relative cost is
\[
 O\!\left(\frac{L_n}{n\log n}+\frac{L_nRM'}{H}\right)=o(1).
\]
For \(p>R\) subdivide the interval for each \(b+c\) into \(O(H/T^{1/5-\eta})\) intervals of lengths comparable to \(T^{1/5-\eta}\). We use the large-divisor count from the proof of [Pandey, Theorem 1.1, Section 2.1](https://arxiv.org/pdf/2401.13981): in an interval \([X,X+H_0]\) with \(H_0\asymp X^{1/5-\eta}\), the number of integers divisible by some \(d^2\) with \(d\ge H_0/X^\eta\) is \(O(H_0 X^{-\eta}\log X)\). The proof bounds each dyadic range of the set of such \(d\) by \(O(H_0/X^\eta)\), and each \(d\) contributes at most one integer. Use a fixed sufficiently small \(\eta\) in that argument. Here \(X\asymp T\) and \(R\gg X^{1/5-2\eta}\). The absolute cost over all large primes and designated good shifts is therefore \(O(L_nH T^{-\eta}\log T)=o(H/M')\). At least one candidate survives, simultaneously realizing every prescription. The intervals are disjoint and ordered for large \(n\); set the finitely many initial terms to \(n!\).

For the translated-window claim, \(b_n\pm1\) for \(n\ge5\) occupies only two classes modulo 4 and at most four classes modulo 9. For \(p\ge5\), the rows \(5\le n<p\), \(p\le n<2p\), and \(n\ge2p\) contribute altogether at most \(4p-8<p^2\) classes modulo \(p^2\); the last range has \(b_n\equiv0\bmod p^2\). This gives the same admissibility and local Euler product lower bound as for factorials in [the translated finite-window proof](joint-squarefree-translated-finite-windows.md). The sizes and number of shifts satisfy the same hypotheses. This holds even for the all-bad prescription, where no fixed shift produces arbitrarily large prefix windows.

## Quantitative rare-pattern law


Let T=n!, H=T^(1/5), K_n=max(2,floor((η/20)log n)), M=∏_{p≤n}p^K_n, and choose b uniformly from [T,T+H] with b≡T mod M. For distinct squarefree integers c with 0<|c|<n/2, prescribe k of them bad and O(n) others good; sets B and G disjoint. For some absolute c0>0, uniformly for 0≤k≤c0 √n the probability of the exact prescribed pattern is
  (1+o(1)) k! e_k((p^(-2))_{p>n}).
Here e_k is the elementary symmetric function (e_0=1). In particular writing S_n=∑_{p>n}p^(-2)∼1/(n log n), the answer is (1+o(1)) S_n^k if k=o(√(n/log n)), and it is (e^(−λ²/6)+o(1))S_n^k if k∼λ√(n/log n). This is a theorem about nearby integers in a factorial congruence class, not the actual integer n!.

All p≤n are harmless for every c being tested as in earlier arguments. Fix small constant γ>0 and put Y=T^(γ/(k+1)), R=T^(1/5−η/2). We can take γ<η/100. Counting p in (Y,R] by CRT individually, and p>R by Pandey, gives probability of any witness beyond Y to any c in B∪G at most
 O(n/Y+n R M/H+n M T^−η log T)
 = O(n/Y+T^(−Ω(1))).
Write V_k=k! e_k((p^(-2))_{p>n}). Since p^(-2)≤1/n² and S_n∼1/(n log n), selecting distinct primes sequentially gives V_k≥S_n^k ∏_{0≤i<k}(1−i/(n² S_n))≥S_n^k exp(−O(k² log n/n)). For k≤c0√n with c0 sufficiently small depending on γ, one has log Y≫k log n with a fixed arbitrarily large factor, so the beyond-Y probability is o(V_k). Truncating V_k to n<p≤Y costs ≤k Y^−1 S_n^(k−1)=o(V_k), either by the same bound or by ignoring all distinctness at the omitted prime. This also covers k=0 by interpreting truncation cost as zero.

For each c let Z_c count witness primes in (n,Y]. If the same prime p>n witnesses two different c, then p² divides nonzero c−c' of absolute value <n, impossible. Hence the expectation of Z=∏_{c∈B}Z_c is the ordered distinct-prime sum V_k restricted to p≤Y, plus O(Y^k M/H) by CRT. If integer variables Z_c are nonnegative, then
  0 ≤ Z−1_{Z>0} ≤ ∑_{c∈B} binom(Z_c,2)∏_{c'∈B,c'≠c} Z_{c'}.
This follows immediately if all variables are ≥1: after dividing by Z, the right side is (1/2)∑(Z_c−1), which is at least 1 unless exactly one Z_c=2 (then both sides equal 1/2). A zero variable makes the left side zero. The right expectations each cost at most V_{k+1}+O(Y^(k+1)M/H). Likewise insisting no witness for each c∈G loses probability ≤E[Z ∑_{c∈G}Z_c]≤|G|(V_{k+1}+O(Y^(k+1)M/H)). Here V_{k+1}≤S_n V_k by picking one additional prime, and (k+|G|)S_n=o(1). Both CRT errors are negligible absolutely even after multiplying by O(n): Y^(k+1)M/H = T^(γ+η/20−1/5+o(1))=T^(−Ω(1)), hence o(V_k). Combined with the large-witness bound this proves the asymptotic.

Birthday correction. Normalize ω_p=p^(-2)/S_n for p>n, so V_k/S_n^k is the probability that k independent samples with law (ω_p) are distinct. PNT gives ∑ω_p²∼log n/(3n), ∑ω_p³≪(log n)²/n², and max ω_p≪log n/n. A union bound settles k=o(√(n/log n)). For k∼λ√(n/log n), factorial moments of the number of equal sample pairs converge to those of a Poisson law of mean λ²/6: for any fixed factorial moment, disjoint sample-pairs give the main term (k²∑ω_p²/2)^r, and any intersecting-pair configuration has a connected component of v≥3 samples, contributing O_r(k^v∑ω_p^v) ≤O_r((k max ω_p)^(v−3) k³∑ω_p³)=o(1); other components contribute bounded factors. Fixed-order Bonferroni inequalities then give the no-repeat probability e^(−λ²/6)+o(1).
