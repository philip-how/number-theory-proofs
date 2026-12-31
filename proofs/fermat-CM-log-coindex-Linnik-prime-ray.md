# Logarithmic residual-index exclusion from CM split-prime class-killers on Linnik prime rays

31 December 2026. AI-assisted quantitative extension of the preceding bounded-coindex prime-ray theorem. The entire ordinary analytic moderate-index menu (index up to log rank divided by a power of loglog rank) is now excluded from the completely split class-killers in the actual CM half-field, along infinitely many explicit prime rays. The statement concerns splitting/class constraints, not absence of those rational primes or squarefree infinitude.

Fix positive integer D. There is an absolute \(\delta>0\), and infinitely many odd primes r (with r∤D), such that setting \(n=D r\), for **any** actual full-native-rank owner p of \(2^n+1\) at even depth in the construction, no good rational prime q≠p dividing \(2^{2n}-1\) with
\[
               (q-1)/\operatorname{ord}_q2
                       \le\delta\log n
\]
has a K-prime that splits completely in its CM torsion field L. No size or index bound on the actual p is imposed. Every fixed moderate menu \(i\le \log d/(\log\log d)^B\) with B>0 (indeed any o(log d) menu uniformly for d≤2n after fixed small d) therefore contributes no ordinary class rank killing on this subsequence.

## 1. The arithmetic conditioning and the true size of r

For each large positive integer C, let \(J_C\) be 8 times the product of primes ≤C+3 times the product of the distinct prime divisors of D. Every positive quadratic fundamental discriminant associated to \(m(m-4)>0\) for integers 4<m≤C+3 divides an integer multiple of this J_C (in fact divides J_C, since its odd part is squarefree, 2-part divides 8). Thus the residue class −1 mod J_C imposes \((m(m-4)/r)=+1\) and \((-1/r)=-1\) simultaneously.

Use the classical unconditional Linnik theorem: for fixed absolute \(L_0>0\) and constant, the least prime in any reduced progression mod J is \(\ll J^{L_0}\). A primary source for a quantitative exponent is T. Xylouris, *On the least prime in an arithmetic progression and estimates for the zeros of Dirichlet L-functions*, Acta Arith. (2011), [journal article](https://www.impan.pl/shop/en/publication/transaction/download/product/83078); no particular sharp exponent is needed here. Let r_C be the least prime congruent to −1 mod J_C. Since \(r_C\ge J_C-1\) and \(\log J_C=(1+o(1))C\) by the prime number theorem,
\[
        (1+o(1))C\le\log r_C\le (L_0+o(1))C.
\]
Hence r_C tends to infinity, \(r_C\nmid D\), and C is comparable to \(\log n_C\) for \(n_C=D r_C\), with absolute comparison constants for sufficiently large C relative to fixed D. In particular there is an absolute \(\delta>0\) such that \(C\ge\delta\log n_C\).

## 2. Uniformity of the bounded coindex proof

Let n=n_C and r=r_C. Suppose a good q≠p in the actual rank bank has coindex \(k_q\le C\). Then \(q\le1+2Cn\), while full-rank native p satisfies \(p\ge1+2n\). All previous no-split arguments hold **uniformly** as C grows like log n, verified here:

- For rational q inert in K, complete splitting at a K-prime over q (either CM type of p) requires \(q+1=hp\) by Frobenius \(-q\). Thus \(h=O(C)\), \(q\ge p-1\), \(d_q\gg n/C\). The congruence \(h\equiv2\bmod d_q\) forces h=2 since \(C^2=o(n)\); q=2p−1 then contradicts inertia of q.
- If p inert and q split in K, purported splitting requires Gaussian Frobenius \(\alpha\equiv1\pmod p\), so \(|\alpha-1|\ge p\), but \(\sqrt q+1=O(\sqrt{Cn})=o(n)\), impossible.
- If both p,q split in K, \(\alpha=1+\pi\beta\), write \(m=N(\beta)\), \(\beta\ne0\). Then
\[
 m\le(\sqrt q+1)^2/p\le C+1
\]
for all large C because \(C=O(\log n)\). Also \(p\le(\sqrt q+1)^2=O(Cn)\) and \(q\gg n\), hence \(d_q\gg n/C\). The divisibility \(d_q\mid m+2\Re(\pi\beta)\) follows as before. Its right-hand magnitude is \(O(C\sqrt n)\) since \(|\pi|\ll\sqrt{Cn}\) and \(|\beta|\ll\sqrt C\). This is smaller than \(d_q\) because \(C^2=o(\sqrt n)\), so exact equation \(2\Re(\pi\beta)=-m\) holds. Thus m is positive even and \(w^2=mp-m^2/4\) for integer w. If m=2 then \(\alpha\) is purely imaginary and its norm square. If m=4 then \(r^2\mid p-1=2D r k_p\), but \(k_p=O(C)\) as derived above, so \(r\mid k_p\) impossible. For m>4 the fixed progression prescribes \((m(4-m)/r)=-1\), impossible given \((2w)^2\equiv m(4-m)\bmod r\). The congruences are nonzero because \(m^2\ll C^2\ll r\).

This proves the claimed uniform logarithmic coindex threshold. All local Frobenius, S-prime decomposition action, and bad-prime class considerations remain those of the previous bounded theorem.

## 3. Class-bank consequence and limitation

At exact b=1 the S-ray χ-multiplicity is \(r_\chi-r_S+1\), where \(r_\chi\) is the ordinary relative class multiplicity and \(r_S\) only arises from completely split K-primes of S. On this log-conditioned prime ray any contribution to \(r_S\) must come from good rank-bank primes with coindex exceeding \(\delta\log n\): all bounded and moderate-menu primes are excluded as class-killers, and the bad-prime and opposite-split-place arguments of the previous theorem still apply. Thus if all good cofactor rank-bank indices are in the moderate menu, exact rank is \(r_\chi+1\), at least two for D even by root-number parity.

No large-index rank-bank prime supply is excluded here and no uniform upper bound on \(r_\chi\) or the S-ray rank is given. The theorem does not show that an arbitrary repeated owner cannot occur, even on the explicit prime ray.
