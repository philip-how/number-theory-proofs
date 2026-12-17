# Singleton factorial endpoint squares in rational phase screens

*AI-assisted proof note. These unconditional tests concern verified phase screens, not unrestricted singleton prime squares.*

Fix an integer \(c\ne0\), a physical row \(n\ge1\), and an odd prime \(p>n\) with \(p\nmid c\). Put \(s=p-1-n\), \(A=(-1)^scs!-1\), and \(E_p(n)=H_n-W_p\bmod p\) with the usual harmonic sum and Wilson quotient. Exact Wilson reflection says that an actual square owner \(p^2\mid n!+c\) has \(p\mid A\) and \(A/p\equiv E_p(n)\bmod p\). For odd p, this congruence along with \(p\mid A\) is also sufficient, by reversing the reflection calculation. In particular this section concerns the actual singleton, not repeated contacts.

If reduced rational \(u/v\) with \(v\ge1\), \(p\nmid v\), represents \(E_p(n)\), then
\[
p^2\mid vA-up.
\]
Either
\[
p^2-|u|p\le v|A|
\]
or literal equality \(vA=up\) occurs. In the latter branch \(v\mid p\), by \(\gcd(u,v)=1\); since \(p\nmid v\), \(v=1\). If \(s\ge2\) is large enough that \(A\ne0\), also \(u\ne0\) and \(u\mid A\), so every prime factor of \(|u|\) is \(>s\), since \(A\equiv-1\bmod s!\). Thus **all noninteger reduced rational phase representatives** obey the displayed square-height bound regardless of their numerators. Every integer phase \(2\le |u|\le s\) obeys it too, and so does phase zero. Among fixed integer phases, only \(u=\pm1\) can be exceptional for arbitrarily large \(s\).

Assume positive \(c\) and odd prime \(n\), with \(2\le s<n\). Then \(s\) is odd, \(A=-cs!-1<0\), and the only potentially exceptional unit phase is \(u=-1\), forcing \(p=cs!+1\). But then \(n=p-1-s=s(c(s-1)!-1)\) is divisible by \(s\), contradiction. The same holds for odd \(n\) whose least prime factor is \(>s\), or more generally \(\gcd(n,s)=1\). For negative \(c\), odd prime \(n+2\) gives the analogous conclusion: now \(u=1\) would force \(p=|c|s!-1\) and \(n+2=s(|c|(s-1)!-1)\). Thus for either signed shift in the respective rows, **all rational representatives with \(|u|\le s\)** satisfy the bound, including integers and zero, and all genuinely noninteger rational representatives satisfy it even without that numerator restriction.

Consequently on positive-\(c\) prime physical rows, a singleton with \(|u|\le s\), \(v\le (s!)^{o(1)}\) has \(p\le (s!)^{1/2+o(1)}\) as \(s\to\infty\), no phase exception. More explicitly \(p\le |u|+\sqrt{v|A|}\), so the same conclusion holds for all noninteger rational representatives with \(|u|\le(s!)^{1/2+o(1)}\), \(v\le(s!)^{o(1)}\). On unrestricted physical rows the unit integer exceptions are literal prime candidates \(p=|c|s!\pm1\), with sign forced by \((-1)^s c\), rather than generic algebraic branches.

Any surviving integer exact phase on positive-\(c\) prime \(n>s\) is \(u=-a\), \(a\ge1\), with \(ap=cs!+1\). In addition to \(a\) being \(s\)-rough, **\(a(s+1)-1\) is \(s\)-rough**: modulo each prime \(\ell\le s\), the equation says \(ap=1\); if also \(a(s+1)=1\), then \(p=s+1\), implying \(\ell\mid n\), contradiction. Equivalently \(a(s+1)-1=cs!-a n\), and both \(a\) and \(n\) are coprime to every \(\ell\le s\). In particular \(\gcd(a-1,s)=1\); this also removes the unit \(a=1\). This double-rough condition is necessary, not a prime-value existence result.

These bounds are a one-prime actual phase screen. They do not bound the abundance of arbitrary Wilson phases or show an unconditional main-case theorem for unrestricted singleton witnesses. For genuinely near-endpoint primes, the unrestricted first-power marker \(p\mid A\) remains the baseline. The difference here is the square-root factorial scale for rational phase screens and the explicit elimination of the exact unit branch on the stated physical rows.


## Higher true depths: root-free local screens with unrestricted lower digits

Suppose \(p^e\mid n!+c\), \(e\ge3\), \(B=(-1)^s c s!\), \(d=e-1\). Exact Wilson reflection gives \(B\equiv F(p)\pmod{p^e}\) where
\[
F(T)=1+\sum_{j=1}^d a_j T^j.
\]
The digits are those of \(-(p-1)!\prod_{j=1}^s(1-p/j)^{-1}\bmod p^e\), with lower coefficients chosen canonically \(0\le a_j<p\) for \(1\le j<d\) and any chosen integer representative \(a_d\) of the top digit. If some prime \(r\le s\) has no root of \(F\) in \(\mathbb F_r\), the literal equality \(B=F(p)\) is impossible. The same conclusion applies on prime physical rows with \(n>s\) if every root modulo such an \(r\) lies in \(\{0,s+1\}\) (the first is excluded already by \(F(0)=1\); the second would give \(r\mid n\)). In the nonexact case \(|B-F(p)|\ge p^e\). For \(|a_d|\le H\) the lower coefficients contribute at most \(1+\sum_{j<d}(p-1)p^j=p^d-p+1\), so \(|F(p)|\le(H+1)p^{e-1}\). Thus
\[
p\le \max(2H+2,(2|c|s!)^{1/e})
\]
in the protected screen. No size condition on the other true digits beyond their canonical sizes is used.

These modular screens cover large fractions of **candidate** phase boxes uniformly in the other actual coefficients:
- At \(e=3\), fix any integer \(a_1\). For each odd prime \(r\le s\), as \(a_2\) ranges mod \(r\), the discriminant \(a_1^2-4a_2\) ranges bijectively over all residues. The \((r-1)/2\) nonsquares give root-free \(F\) (they force \(a_2\ne0\bmod r\)). Let \(z=\min(s,\frac1{10}\log(2+H))\), \(Q=\prod_{3\le r\le z}r\). For large \(H\), \(\log Q\le 2z\), so \(Q\le (2+H)^{1/5}\). CRT counts at most a fraction \(\exp(-c\pi(z))\) of residue classes mod \(Q\) as unprotected, with an absolute \(c>0\). Counting in the integer interval \([-H,H]\) changes this by at most a factor \(1+Q/(2H+1)\). Uniform in every value of \(a_1\), the unprotected fraction is \(O(\exp(-c'\,z/\log z))\) as \(z\to\infty\).
- For fixed \(e\ge4\), fix all coefficients other than \(a_{d-1},a_d\). At each odd prime \(r\), these two candidates give independent uniformly distributed values of \(F(x)\), \(F(y)\) at any distinct nonzero \(x,y\), by determinant \(x^{d-1}y^{d-1}(y-x)\ne0\). Each \(F(x)\) individually is uniform. If \(R\) is the number of roots of \(F\) mod \(r\), then \(R\le d\), \(\mathbb ER=(r-1)/r\), and \(\mathbb E\binom R2=\binom{r-1}{2}/r^2\). Since \((R-1)_+\ge(2/d)\binom R2\),
\[
\Pr(R=0)=1-\mathbb ER+\mathbb E(R-1)_+\ge 1/r+\frac{2}{d}\frac{\binom{r-1}{2}}{r^2}.
\]
Thus a fraction bounded below in terms of \(e\) is protected at each odd \(r\), uniformly in all fixed lower coefficients. In the rectangle \(0\le a_{d-1}<p\), \(-H\le a_d\le H\), take the above \(z\) replacing \(H\) by \(\min(H,p)\) in its definition. CRT gives complementary fraction \(O_e(\exp(-c_e z/\log z))\) by bounding incomplete residue boxes by the corresponding complete box count times \((1+Q/p)(1+Q/(2H+1))\). An unrestricted canonical lower digit can thus be included in the candidate count without weakening the height bound.

None of these finite grid counts assert equidistribution, independence, or even one occurrence of any fixed candidate at actual owners. The unconditional statement is the implication at each actual owner whose true digits lie in a protected box. At depth two the rational phase theorem in the preceding section is sharper for its particular screen.


## Balanced digits remove the height restriction from the local test

One may instead choose every actual digit \(a_j\), \(1\le j<e\), in the balanced interval \([-(p-1)/2,(p-1)/2]\), recursively keeping the constant digit equal to 1. Then \(|F(p)|\le1+(p^e-p)/2\le p^e/2\) for \(p\ge3\). In the root-free screen a nonexact contact therefore gives \(p^e\le2|c|s!\) without any restriction on the balanced highest digit. The same CRT candidate arguments apply to the entire balanced interval of length \(p\) in the highest coordinate at depth three, and in the two highest coordinates at larger fixed depths. With \(z=\min(s,\frac1{10}\log p)\), the fraction of candidates not covered is \(O_e(\exp(-c_e z/\log z))\) when \(z\to\infty\). As before, this is a bound on candidate phase grids, not on the frequency of actual contacts outside the screen.
