# Growing admissible menus of power-free shifted exponential values

30 December 2026. A finite-window averaged result extending the fixed-menu density criterion in [this note](https://github.com/philip-how/number-theory-proofs/blob/c1ff99925a77b0c3308050e457426ab730699637/proofs/dyadic-multi-shift-averaged-density.md), §8. It does not assert infinitely many good exponents at a fixed shift.

## 1. Statement

Fix integers \(a\ge2\), the base, and \(h\ge2\), the free exponent. Let \(X\to\infty\), and consider a menu of \(k=k(X)\ge1\) integer offsets \(b_i\) with \(|b_i|\le X\) and signs \(\varepsilon_i\in\{-1,1\}\). At shift \(1\le c\le X\), call \(j\) good if all \(a^j+\varepsilon_i(c+b_i)\) are positive and \(h\)-free, i.e. not divisible by any prime \(h\)th power. For \(p\nmid a\) let \(\omega_p=\operatorname{ord}_{p^h}(a)\); for \(p\mid a\) set \(\omega_p=1\), using \(a^j\equiv0\pmod{p^h}\) for \(j\ge h\).

We may restrict \(c\) to any fixed progression \(c\equiv c_0\pmod {M_0}\), \(M_0\ge1\). Define \(C_p=\{u\bmod p^h:u\equiv c_0\pmod{\gcd(M_0,p^h)}\}\) and let \(U_k\) be the finite set of primes \(p\) with \(|C_p|\le k\). The menu is admissible if some \(j\ge h\), equivalently some residue modulo the lcm of \(\omega_p\) for \(p\in U_k\), satisfies
\[
 C_p\not\subseteq \{-b_i-\varepsilon_i a^j\bmod p^h:1\le i\le k\}\quad(p\in U_k).
\]
For \(M_0=1\) this is precisely the test at \(p^h\le k\). For \(a=2,h=2,M_0=2,c_0=1\) and even offsets, the prime 2 is automatically harmless.

Fix constants \(0\le\mu<1\) and \(\kappa>0\) such that
\[
 \kappa<\frac{(1-\mu)^{h-1}}{(h-1)^{h-2}} .
\tag{1}
\]
If the menu is admissible, \(k\le \kappa(\log\log X)^{h-1}\log\log\log X\) and \(1\le m\le(\log X)^\mu\), then uniformly over such menus at least
\[
 \gg_{a,h,M_0,\mu,\kappa} X\exp(-C_{h,M_0}k^{1/h})
\tag{2}
\]
integer shifts in the progression have at least \(m\) good exponents, all in a common explicitly constructed interval \(j\in[\log_a(3X),\log_a(3X)+o(\log X)]\). A family with \(k=o((\log\log X)^{h-1}\log\log\log X)\) is covered by arbitrarily small fixed \(\kappa\). In that smaller-menu case almost all shifts in the constructed low-prime cylinder have \((1-o(1))R\) good exponents among its \(R\) predetermined candidates, provided \(1\le R=O((\log X)^\mu)\).

For squares, (1) is simply \(\kappa+\mu<1\). Thus a menu growing as a fixed suitably small multiple of \(\log\log X\log\log\log X\) can have a growing power of \(\log X\) simultaneous squarefree representations on a uniformly quantified set of shifts. No such bound at a prescribed \(c\) follows.

## 2. Low-prime period length

We use the prime number theorem and the classical two-linear-form Selberg upper-bound sieve (Halberstam–Richert, *Sieve Methods*, Chapters 2 and 5). In particular for fixed \(s\ge1\), the number of primes \(q\le Y\) with \(s q+1\) also prime is \(O_s(Y/(\log Y)^2)\). The two forms have two distinct roots modulo primes not dividing \(s\); if a fixed local obstruction intervenes, only finitely many exceptions can be prime pairs.

For \(B\to\infty\) put \(D_B=\operatorname{lcm}_{p\le B,\ p\text{ prime}}(p-1)\). We claim \(\log D_B=o(B)\). Fix an integer \(C>2\). Prime-power contributions \(q^\nu\mid D_B,\ q^\nu\le B/C\), each weighted by \(\log q\), sum to at most \(\psi(B/C)\), the Chebyshev function. Contributions with \(\nu\ge2\) and \(q^\nu>B/C\) have total \(O(\sqrt B\log^2 B)\), since \(q\le\sqrt B\). A remaining prime \(q>B/C\) divides \(p-1\) for a prime \(p\le B\), hence \(p=sq+1\) with \(1\le s<C\). The fixed-coefficient upper-bound sieve makes their count \(O_C(B/\log^2 B)\), so their logarithmic weight is \(o(B)\) for fixed \(C\). PNT gives \(\limsup\log D_B/B\le1/C\), and \(C\to\infty\) proves the claim.

Let \(L_B=\operatorname{lcm}_{p\le B}\omega_p\). For \(p\nmid a\), \(\omega_p\mid\varphi(p^h)=p^{h-1}(p-1)\). Therefore \(L_B\mid D_B\prod_{p\le B}p^{h-1}\), so
\[
 \log L_B\le (h-1+o(1))B.
\tag{3}
\]
This covers \(p=2\) unchanged using the order divisor; primes \(p\mid a\) have period one in the stabilized range.

## 3. Admissible low-prime cylinder

Choose a constant \(\beta>0\) such that \((h-1)\beta+\mu<1\) and \(\kappa<(h-1)\beta^{h-1}\); condition (1) gives such a choice. Put \(B=\beta\log\log X\). The set \(U_k\) lies among primes dividing \(M_0\) and primes \(p\le k^{1/h}\); for large \(X\) it lies in \(p\le B\), since \(k^{1/h}=o(B)\). Choose a representative \(j_0\ge h\) of an admissible residue modulo \(\operatorname{lcm}_{p\in U_k}\omega_p\), and take its residue modulo \(L_B\). At every prime \(p\le B\) some member of \(C_p\) avoids the forbidden set of at most \(k\) residues: for \(p\in U_k\) by admissibility, otherwise by cardinality. Let \(A\) be the number of residues modulo
\[
 M=\operatorname{lcm}(M_0,\prod_{p\le B}p^h)
\]
lying in the progression and avoiding all these low-prime sets. They form a nonempty cylinder; by CRT its conditional relative mass \(\Delta=A M_0/M\) equals the product of the retained fractions in \(C_p\) over \(p\le B\).

At fixed primes dividing \(M_0\) the retained fractions are bounded below by a fixed positive constant since at least one residue survives. At other primes \(p\le(2k)^{1/h}\), retain at least \(p^{-h}\). Their total logarithmic loss is at most \(h\theta((2k)^{1/h})=O_h(k^{1/h})\), using elementary prime number bounds. At larger primes \(p>(2k)^{1/h}\) the logarithmic loss is at most \(2k/p^h\), whose sum is \(O_h(k^{1/h})\) by integral comparison even over all integers. Thus
\[
 \Delta\ge c_{h,M_0}\exp(-C_h k^{1/h}).
\tag{4}
\]
The number of actual shifts in the cylinder is \(AX/M+O(A)\), and \(M\le M_0\exp((h+o(1))B)=(\log X)^{O_h(1)}\), so rounding is relatively negligible.

## 4. Candidate exponents and large-prime losses

Take a fixed \(\theta_0\in(\kappa/((h-1)\beta^{h-1}),1)\). Choose \(R=\lceil m/(1-\theta_0)\rceil\) distinct exponents all congruent to \(j_0\bmod L_B\), beginning with the least member strictly above \(\max(h,\log_a(3X))\) and taking consecutive points in that class. They lie within \(R L_B=o(\log X)\) above the starting threshold by (3), the choice of \(\beta\), and \(m\le(\log X)^\mu\). All \(kR\) resulting shifted values are positive and at most \(X^{1+o(1)}\), uniformly for \(1\le c\le X\). All divisors \(p^h,\ p\le B\), are excluded for every candidate on each cylinder residue.

For a fixed candidate \(j\), form \(i\), and prime \(p>B\), bad shifts in any allowed residue modulo \(M\) belong to one residue modulo \(p^h\). As \(p>B\) avoids prime factors of \(M\) for sufficiently large \(X\), CRT bounds their number by \(X/(M p^h)+1\). Only primes \(p\le X^{1/h+o(1)}\) can divide a positive value by \(p^h\). The union of large-prime contacts for a single candidate thus has size at most
\[
 AXk/M\sum_{p>B}p^{-h}+Ak X^{1/h+o(1)} .
\]
PNT and partial summation give \(\sum_{p>B}p^{-h}\sim[(h-1)B^{h-1}\log B]^{-1}\). Divide by \(AX/M+O(A)\), the number of actual cylinder shifts. Since \(k M X^{1/h-1+o(1)}=o(1)\), the bad fraction is at most
\[
 \frac{\kappa}{(h-1)\beta^{h-1}}+o(1)
\tag{5}
\]
uniformly for candidates and menus. If \(k=o(B^{h-1}\log B)\), the bound is \(o(1)\).

Average (5) over the \(R\) candidates. Markov's inequality shows a positive fraction of cylinder shifts (at least \(1-\kappa/[(h-1)\beta^{h-1}\theta_0]-o(1)\)) have bad-candidate fraction at most \(\theta_0\). Each has at least \((1-\theta_0)R\ge m\) good exponents. Combining with (4) proves (2). In the smaller-menu case use a threshold tending to zero and at least the square root of the uniform bound in (5); almost all cylinder shifts then have \(1-o(1)\) of their candidates good, with \(R=O((\log X)^\mu)\) arbitrary.

## 5. Fixed-size endpoint

For fixed \(k\), take a fixed sufficiently large \(B\) containing the finite test and with \(k\sum_{p>B}p^{-h}<1/4\). Then \(L_B,M\) are bounded independently of the menu and \(X\). For any fixed \(1<\alpha<h\), choose all candidate exponents in the common residue class between \(\log_a(3X)\) and \(\alpha\log_a X\). Their number \(R\gg_{a,B,\alpha}\log X\), with every resulting value \(O(X^\alpha)\). The rounding term in the per-candidate bad fraction is now \(O(k M X^{\alpha/h-1})=o(1)\); the main term is below \(1/4\). Markov with threshold \(1/2\) gives at least a fixed positive fraction of cylinder shifts each with \(\gg_{a,h,M_0,k,\alpha}\log X\) good exponents. Thus the fixed-size admissible-menu endpoint achieves order \(\log X\), uniformly even for varying offsets of height at most \(X\).

All arguments use finite local admissibility, PNT, and the fixed two-form upper bound for (3). The low-prime cylinder can depend on the menu and \(X\). In particular the lower bound is not a density theorem for a prescribed fixed shift, nor a proof of Erdős #1102.


## 6. Prime translating shifts

The same conclusions hold with \(c\) restricted to primes in the fixed progression, with the following modifications. Require \(\gcd(c_0,M_0)=1\) (automatically true for modulus one), replace \(C_p\) by its subset of unit residues \(C_p^\times\), and define \(U_k\) by \(|C_p^\times|\le k\). The resulting unit-residue admissibility test replaces the previous one. The number of prime translating shifts in (2) is then at least
\[
 \gg_{a,h,M_0,\mu,\kappa} \frac{X}{\log X}\exp(-C_{h,M_0}k^{1/h}).
\tag{6}
\]
The fixed-size endpoint in §5 also holds for prime shifts. This uses the classical Siegel–Walfisz and Bombieri–Vinogradov theorems for primes in arithmetic progressions.

Indeed \(U_k\) lies among primes dividing \(M_0\) and primes with \(p^{h-1}(p-1)\le k\), hence inside \(p\le B\) for large \(X\). Choose the same type of admissible exponent class, and a cylinder of \(A\) reduced residues modulo \(M\). Its relative fraction of reduced residues, conditional on the progression, is \(\Delta^\times=A\varphi(M_0)/\varphi(M)\). At fixed primes dividing \(M_0\) the retained fraction is bounded below by a fixed positive constant. At other primes up to \((4k)^{1/h}\) retain at least \(1/\varphi(p^h)\ge p^{-h}\), and at larger primes the logarithmic loss is at most \(2k/\varphi(p^h)\le4k/p^h\). Thus the argument of (4) gives \(\Delta^\times\ge c_{h,M_0}\exp(-C_h k^{1/h})\). Siegel–Walfisz applies uniformly since \(M\) is bounded by a fixed power of \(\log X\). Taking its error exponent sufficiently large, the actual number of cylinder primes is \((1+o(1))A\operatorname{Li}(X)/\varphi(M)\). The same estimate also holds for fixed \(B,M\) as in §5.

For one candidate and one form, split large-prime divisors at \(Z=X^{1/(4h)}\). If \(B<p\le Z\), an allowed residue modulo \(M\) together with the forbidden residue modulo \(p^h\) gives a class modulo \(M p^h\). When reduced, its prime count is \(\operatorname{Li}(X)/(\varphi(M)\varphi(p^h))\) plus the prime-counting error. The moduli \(M p^h\) are distinct and at most \(X^{1/4+o(1)}\). Bombieri–Vinogradov, in the form with maximal absolute error per modulus and arbitrarily large logarithmic saving for \(q\le X^{1/2}/(\log X)^C\), bounds the sum of errors over these moduli by \(O_D(X/(\log X)^D)\) for any fixed \(D\). Multiplying by at most \(Ak\) for choices of class and form remains \(o(A\operatorname{Li}(X)/\varphi(M))\) for sufficiently large fixed \(D\). A nonreduced class can contain at most the prime \(c=p\) since the class was reduced modulo \(M\). Such exceptions have total at most \(Ak Z\), which is negligible in the same comparison.

For \(p>Z\) use the all-integer bound instead. The total is at most \(Ak[X/M\sum_{p>Z}p^{-h}+P_{\max}]\), where \(P_{\max}\le X^{1/h+o(1)}\) in the growing result or \(P_{\max}=O(X^{\alpha/h})\) in §5. Dividing by \(A\operatorname{Li}(X)/\varphi(M)\) gives \(o(1)\) because the tail beyond \(Z\) is \(O(Z^{1-h})\) and \(P_{\max}=X^{1-\delta+o(1)}\) for a fixed \(\delta>0\). The total relative bad fraction for this candidate is therefore at most
\[
 k\sum_{p>B}\frac{1}{\varphi(p^h)}+o(1).
\]
As \(B\to\infty\), the sum is asymptotic to \(1/((h-1)B^{h-1}\log B)\), the same as for \(p^{-h}\); this follows from the PNT tail estimate and the factor \(p/(p-1)=1+O(1/B)\). For a fixed menu choose fixed \(B\) large enough that the displayed main term is below \(1/4\). Applying exactly the candidate-averaging Markov argument of §§4–5 gives the assertion and (6).

## 7. Prime candidate exponents at fixed menu size

For a fixed \(k\), suppose in addition that the relevant admissibility test (ordinary-shift or unit-residue-shift) admits a residue relatively prime to the finite-test period. It can be extended to a reduced residue modulo the fixed \(L_B\): preserve its residues on common primes and select units on the newly introduced prime coordinates. For primes not in the test, avoidance of the forbidden set holds by cardinality as before. The low-prime cylinder is then unchanged in construction, and the prime number theorem in a fixed arithmetic progression gives \(R\gg \log X/\log\log X\) prime candidate exponents between \(\log_a(3X)\) and \(\alpha\log_a X\) with \(1<\alpha<h\). The same per-candidate estimates and Markov averaging show that a fixed positive fraction of the cylinder shifts (ordinary or prime, respectively) have \(\gg\log X/\log\log X\) such prime good exponents. The finite-test period has only boundedly many choices for fixed \(k,h,M_0,a\), so constants may be taken uniform over menus under the reduced-residue condition.
