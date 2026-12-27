# Sharp simultaneous square banks in \(2^n-1\) and \(2^n+1\)

AI-assisted research, 27 December 2026. The order-color density calculation is unconditional. The application uses a precise ordinary-prime lower-density assertion in a recent preprint as a named input, not an independently established theorem in this note. It needs no GRH. Section 6 additionally proves the unconditional sharp weighted asymptotic for simultaneous native-depth excess banks restricted to primes dividing the exponent; that theorem does not need the preprint input at all. The results establish many recurrent bad rows, not squarefree infinitude or a resolution of Erdős #1102.

## 1. Statement and named input

Call an odd prime \(p\) ordinary when \(2^{p-1}\not\equiv1\bmod p^2\), and write \(d_p=\operatorname{ord}_p(2)\). Assume the ordinary-prime lower relative density is strictly greater than \(1/3\):
\[
 \liminf_{X\to\infty}
 \frac{\#\{p\le X:p\text{ ordinary}\}}{\pi(X)}>\frac13.           \tag{A}
\]
For the explicit numerical margins below, we use the stronger bound \(>0.336767575\) stated in [Ogarko, arXiv:2612.36233v2, Theorem 1.1 (24 December 2026)](https://arxiv.org/pdf/2612.36233v2). The proof below only requires (A) for its qualitative and order-of-growth conclusions, and does not independently verify the recent determinant preprint or its reported Lean formalization.

For each fixed integer \(h\ge2\), for every sufficiently large \(N\) there exists a positive integer \(n\le N\) such that **both** \(2^n-1\) and \(2^n+1\) have \(\gg_h\log N/\log\log N\) distinct ordinary prime divisors of exact depth \(h\). The prime banks for the two signs are disjoint, and their exact-depth conditions hold on one common infinite arithmetic progression of integer exponents. In fact the same conclusion holds with each bank's depths prescribed independently in advance subject to any fixed upper bound \(H_0\ge2\) and the lower bound 2. Every selected prime may be taken larger than any fixed constant. The implied constants depend also on the positive margin in (A).

The simplification underlying the result is that large primes in the same height range need not have mutually coprime orders: for the exact-square depths considered, a possible cross factor appearing once in another selected prime's tame order causes no obstruction at all.

## 2. Exact relative densities of the order colors

For \(e\ge0\) let
\[
 \mathcal C_e=\{p\ne2:v_2(d_p)=e\}.
\]
Then the natural relative prime densities exist unconditionally and are exactly
\[
 \delta_0=\delta_1=\frac7{24},\qquad
 \delta_2=\frac13,\qquad
 \delta_e=\frac1{3\cdot2^e}\quad(e\ge3).                         \tag{1}
\]
In particular the largest color has density exactly \(1/3\).

Here is a finite Chebotarev proof including the full two-power tower. Let \(m\ge3\), \(F_m=\mathbb Q(\zeta_{2^m})\), \(E_m=F_m(2^{1/2^m})\). The real square root of 2 is in \(F_m\), but is not a square in \(F_m\), since then the real fourth root of 2 would be in an abelian extension of \(\mathbb Q\). The latter is impossible: its degree is 4 by Eisenstein and its real generated field is not normal. This non-square condition lifts by the usual root-of-unity argument: if \((\sqrt2)^a\) is a \(2^{m-1}\)-th power in \(F_m\) with \(v_2(a)<m-1\), extracting the common power introduces only a \(2^{m-2}\)-th root of unity (itself a square in \(F_m\)), contradicting the initial non-square condition after dividing \(a\) by its exact power of 2. Thus Kummer theory gives
\[
 [E_m:F_m]=2^{m-1}.
\]
The Galois action on \(\zeta_{2^m}\) is specified by the unit \(u\bmod 2^m\), and on \(2^{1/2^m}\) by multiplication by \(\zeta_{2^m}^x\), \(x\bmod2^m\). Its action on the already-present \(\sqrt2=\zeta_8+\zeta_8^{-1}\) forces \(x\) even exactly when \(u\equiv1,7\bmod8\). By the degree just proved this is the only condition; for each \(u\) the allowed \(x\)'s are uniformly distributed in their parity class among Galois group elements.

For an odd prime \(p\) put \(j=v_2(p-1)\). The cases \(p\equiv3,5,7\bmod8\) give respectively \(e=1,2,0\), by the ordinary quadratic symbol of 2 and \(j=1,2,1\) respectively. Each case has density \(1/4\).

For \(p\equiv1\bmod8\) one has \(j\ge3\). For fixed \(j<m\), the Frobenius translation \(x\bmod2^j\) is uniformly even with respect to finite Chebotarev sampling. Its \(2\)-adic valuation truncated at \(j\) equals the \(2\)-part of the residual index of 2 (via the \(2^j\)-th power residue symbol, or the discrete log in the residue cyclic group modulo a unit). Therefore \(e=j-v_2(x)\) when \(x\ne0\bmod2^j\), and \(e=0\) for \(x=0\). Conditional on \(j\), the probability of \(x=0\) is \(2^{1-j}\), and that of \(v_2(x)=j-e\) for \(1\le e<j\) is \(2^{-(j-e)}\). The density of primes of a given \(j\) is \(2^{-j}\). These conjugation-invariant conditions are represented by finite Galois fields, so Chebotarev gives the probabilities just used. The remaining deep tail \(p\equiv1\bmod2^m\) has density \(2^{1-m}\to0\); no GRH needed to pass to the limit.

The resulting mass for \(e=0\) or \(e=1\) in \(p\equiv1\bmod8\) is \(\sum_{j\ge3}2^{1-2j}=1/24\); for \(e=2\) it is \(\sum_{j\ge3}2^{2-2j}=1/12\); and for \(e\ge3\) it is \(\sum_{j\ge e+1}2^{e-2j}=1/(3\cdot2^e)\). Adding the other residue classes proves (1). In particular the tail \(e>H\) for \(H\ge2\) has density \(1/(3\cdot2^H)\), either by subtracting the finite-color densities from 1 or from the same convergent geometric sum.

## 3. Two large color banks among primes \(p>\sqrt X\)

Let \(\eta>0\) be a fixed margin in (A). Choose a fixed \(H\ge2\) so large that \(\sum_{e>H}\delta_e<\eta/4\). The primes at most \(\sqrt X\) contribute \(o(\pi(X))\), and the order tail does not require a uniform estimate in \(H\) because \(H\) is fixed. Consequently for all sufficiently large \(X\), ordinary primes \(p\) in \((\sqrt X,X]\) with color \(e\le H\) number at least \((1/3+\eta/2)\pi(X)\). By (1), each individual color has at most \((1/3+o(1))\pi(X)\) primes in total. The largest occupied color leaves \(\gg_\eta\pi(X)\) other ordinary primes in these boundedly many colors. At least two distinct colors therefore contain \(\gg_\eta\pi(X)\) ordinary primes in \((\sqrt X,X]\). The selected colors may vary with \(X\), which is harmless since the construction is for every sufficiently large \(X\); no fixed-color assertion is used.

For concreteness, using the cited preprint bound and \(H=10\), the retained mass is at least
\[
 (0.3367-1/(3\cdot2^{10})-o(1))\pi(X).
\]
After subtracting the largest possible class \((1/3+o(1))\pi(X)\), more than \(0.0030\pi(X)\) primes remain for all large \(X\). There are at most ten remaining colors, so the two largest each contain at least \(\pi(X)/4000\) primes for all sufficiently large \(X\). Pick two such colors, with \(0\le e_-<e_+\le10\), and from each pick \(M=\lfloor\pi(X)/4000\rfloor\) distinct primes. Denote the lower-color bank by \(\mathcal B_-\) and the higher-color bank by \(\mathcal B_+\).

## 4. Direct exact-depth construction without wild conflict deletion

For each selected prime \(p\) write \(d_p=2^{e_p}u_p\) with \(u_p\) odd, and let
\[
 L=\operatorname{lcm}_{p\in\mathcal B_-\cup\mathcal B_+} u_p .
\]
All selected primes are \(>\sqrt X\), while every selected order is less than \(X\). Consequently for every selected \(p\), \(v_p(L)\le1\): none of the original tame moduli could be divisible by \(p^2\). There may be cross divisibilities \(p\mid u_q\); they are allowed and no prime needs to be removed for them.

Independently prescribe an integer \(h_p\ge2\) for each selected prime and define
\[
 n=2^{e_+-1}L
       \prod_{p\in\mathcal B_-\cup\mathcal B_+}
                      p^{\,h_p-1-v_p(L)}.                        \tag{2}
\]
Every exponent in the product is nonnegative. This simultaneously gives
\[
  v_2(n)=e_+-1,\qquad v_p(n)=h_p-1
       \quad (p\in\mathcal B_-\cup\mathcal B_+),
\]
and \(u_p\mid n\) for each selected prime. For \(p\in\mathcal B_-\), one has \(e_p=e_-<e_+\), hence \(d_p\mid n\). For \(p\in\mathcal B_+\), one has \(d_p/2\mid n\) and \(n/(d_p/2)\) odd, hence \(2^{d_p/2}\equiv-1\bmod p\) and \(2^n\equiv-1\bmod p\).

An ordinary prime has \(v_p(2^{d_p}-1)=1\) by LTE applied to the factor \((p-1)/d_p\) coprime to \(p\); if \(d_p\) is even then \(v_p(2^{d_p/2}+1)=1\) as well since the other factor is a \(p\)-unit. The usual LTE formula therefore gives
\[
 \begin{cases}
 v_p(2^n-1)=1+v_p(n)=h_p, &p\in\mathcal B_-,\\
 v_p(2^n+1)=1+v_p(n)=h_p, &p\in\mathcal B_+ .
 \end{cases}                                                     \tag{3}
\]
This proves independently prescribed exact depths for the two banks on the same row. In fact the congruence class of \(n\bmod P\), with
\[
       P=2n\prod_{p\in\mathcal B_-\cup\mathcal B_+}p,
\]
preserves the exact valuations, the tame divisibilities, and the exact \(2\)-adic valuation of \(n\), so all its positive exponents satisfy (3). This is a genuine infinite common arithmetic progression. The two signs cannot share any selected odd prime (their difference is 2), as also ensured by the distinct colors.

## 5. Row-size estimate

Suppose all prescribed exact depths have a fixed bound \(h_p\le H_0\). Since each \(u_p<X\) and each selected \(p<X\), (2) gives
\[
        n\le 2^H X^{\sum_p h_p}
          \le 2^H X^{2H_0 M}.
\]
With \(M=\lfloor\pi(X)/4000\rfloor\) as above, the prime number theorem implies \(M\le X/(2000\log X)\) for all large \(X\); hence \(\log n\le H\log 2+(H_0/1000)X\). For every sufficiently large \(N\), take \(X=(100/H_0)\log N\), which tends to infinity. The bound is then \(n<N\) (with ample margin), while the PNT gives
\[
 M\gg_{H_0}\frac{\log N}{\log\log N}.
\]
This proves the asserted quantitative simultaneous exact-depth banks for every sufficiently large \(N\), not just a subsequence. In the formulation under (A) alone, the same proof uses sufficiently small constants depending on \(\eta\) in place of 4000 and \(100/H_0\).

All selected primes satisfy \(p>\sqrt X\), so unbounded banks force unbounded actual rows. The elementary identity \(2^n\pm2^v=2^v(2^{n-v}\pm1)\) for fixed \(v\ge0\) and \(n>v\) transfers the result to simultaneous shifts \(\pm2^v\), with the extra power-of-two factor irrelevant to the odd prime depths. If \(v\ge2\) that factor of course already blocks squarefreeness. These dense recurring bad banks do not show that every sufficiently large exponent has a square owner, nor that squarefree exponents are infinite.


## 6. Unconditional optimal banks of exact relative depth above the native depth

There is a stronger unconditional counting theorem if the absolute depth prescribed in §§1–5 is replaced by the depth **in excess of each prime's own native depth**. It needs neither the named ordinary-prime input (A), GRH, nor any bound on the number of Wieferich primes.

For an odd prime \(p\), put
\[
 s_p=v_p(2^{d_p}-1)\ge1.
\]
Fix two positive integers \(k_-,k_+\). For an integer \(n\ge1\) let
\[
 \begin{split}
 A_-(n;k_-)&=\#\{p\mid n:p\text{ odd prime},
                             \ v_p(2^n-1)=s_p+k_-\},\\
 A_+(n;k_+)&=\#\{p\mid n:p\text{ odd prime},
                             \ v_p(2^n+1)=s_p+k_+\}.
 \end{split}
\]
Then, **unconditionally**,
\[
 \max_{1\le n\le N}\min\{A_-(n;k_-),A_+(n;k_+)\}
 \ \sim\ \frac{1}{k_-+k_+}\frac{\log N}{\log\log N}.              \tag{4}
\]
In particular at \(k_-=k_+=1\), on common actual rows both signs admit
\((1/2-o(1))\log N/\log\log N\) distinct square-owning primes which themselves divide the exponent. This coefficient is optimal for such primes. The absolute depths are not asserted to be 2, since \(s_p\) may exceed 1. The result also yields arbitrary independently assigned bounded positive excesses \(k_p\) on each finite simultaneous bank as in the direct construction below.

A simple unconditional non-optimal lower bound already follows from picking \(p\equiv7\bmod8\) and \(p\equiv3\bmod8\), which have colors \(0,1\) and density \(1/4\) each by the PNT in arithmetic progressions. The construction (2) with \(h_p-1\) replaced by \(k_p\ge1\) gives relative exact depth \(s_p+k_p\) simultaneously, by LTE, without ordinariness. The sharp coefficient in (4) comes from arranging that arbitrarily many eligible primes have small **odd tame order part**, rather than using the rough product of all selected orders.

### 6.1. Arbitrarily large supply of small odd order parts

For \(p\ne2\), write \(i_p=(p-1)/d_p\) for the residual index and \(u_p=d_p/2^{v_2(d_p)}\) for the odd order part. Let \(\mathcal L\) be any fixed finite menu of odd primes, and define the squarefree divisor of the residual index
\[
               J(p)=\prod_{\substack{\ell\in\mathcal L\\
                                      \ell\mid i_p}}\ell .
\]
For a prime \(p\) chosen by natural relative prime density, the events
\(\ell\mid i_p\) for \(\ell\in\mathcal L\) are mutually independent with probabilities \(1/(\ell(\ell-1))\), and this finite family of events is independent of every fixed \(2\)-adic order color \(\mathcal C_e\) from (1). We give the field justification to avoid any implicit Artin conjecture.

For odd \(\ell\) the event means that \(p\) splits completely in
\[
                   K_\ell=\mathbb Q(\zeta_\ell,2^{1/\ell}).
\]
The degree is exactly \(\ell(\ell-1)\): the real \(\ell\)-th root of 2 has degree \(\ell\) and generates a nonnormal real field, hence is not in the cyclotomic field; Kummer degree is \(\ell\). The Galois group is the full affine group of a translation modulo \(\ell\) and a multiplier in \((\mathbb Z/\ell)^\times\). Its derived subgroup is the translation group (commutation with multiplier \(-1\) gives all translations), so its maximal abelian field is \(\mathbb Q(\zeta_\ell)\). These fields for distinct odd primes are linearly disjoint jointly: induct in increasing \(\ell\); the preceding compositum has degree with prime divisors strictly less than \(\ell\). Its intersection with the new field is Galois of degree prime to \(\ell\), hence the quotient kills translations and lies in \(\mathbb Q(\zeta_\ell)\). The preceding maximal abelian field, by induction and the direct product group, is the product of the other cyclotomic fields; it has trivial intersection with \(\mathbb Q(\zeta_\ell)\) by coprime conductors. This proves the direct product assertion.

For the two-power field \(E_m=\mathbb Q(\zeta_{2^m},2^{1/2^m})\) in §2, its maximal abelian field is \(F_m=\mathbb Q(\zeta_{2^m})\). Indeed in the affine triple description reduced here to one translation \(x\), the kernel over \(F_m\) consists of even translations. Commutation with complex conjugation \((0,-1)\) gives all translations divisible by 4. Taking an element with multiplier \(u=3\), hence \(x\) odd, its commutator with complex conjugation gives translation \(-2x\equiv2\bmod4\); together these generate every even translation. Since the quotient by translations is abelian, this proves the asserted maximal abelian field. Its degree over \(\mathbb Q\) is a power of 2. Any common Galois subfield with the odd-prime compositum must therefore kill that compositum's derived group (of odd order), so is abelian in both fields. It lies in the intersection of the corresponding cyclotomic maximal abelian fields, which have coprime conductors and intersect trivially. Thus the two-power field and any finite odd menu compositum are linearly disjoint.

It follows by finite Chebotarev that for each fixed finite menu the odd residual-index events have the claimed product law and are independent of every finite-level two-primary order condition. Letting the two-primary cutoff \(m\) increase in the proof of (1) transfers independence to the full color \(\mathcal C_e\), since the unresolved tail \(p\equiv1\bmod2^m\) has density tending to zero; the odd menu remains fixed throughout. All these are finite Chebotarev applications with a controlled tail, with no GRH assumption.

Writing \(\mathbb E_{\mathcal L}\) for expectation in this finite odd law, we have consequently
\[
       \mathbb E_{\mathcal L} J
       =\prod_{\ell\in\mathcal L}
              \left(1+\frac{\ell-1}{\ell(\ell-1)}\right)
       =\prod_{\ell\in\mathcal L}(1+1/\ell).                    \tag{5}
\]
This can be made arbitrarily large by choosing larger but still finite menus, by the divergence of the reciprocal prime sum. In particular it does not require a limiting full residual-index density.

For fixed \(e=0\) or \(1\), partition primes by the finite possibilities \(J(p)=j\). In a class with that value, \(j\mid i_p\), and therefore \(u_p\le(p-1)/(2^e j)\). Every prime in this class with \(p\le2^e j Z\) has \(u_p\le Z\). By the exact density and independence just proved, the number of these primes, summed over the disjoint \(j\) classes, is
\[
  \left(\delta_e\,2^e\mathbb E_{\mathcal L}J+o(1)\right)
                      \frac{Z}{\log Z}\qquad(Z\to\infty).       \tag{6}
\]
Here all factors \(2^e j\) are fixed before \(Z\to\infty\), so the ordinary prime number theorem and the finite density statements suffice for each class. The largest possible \(2^e j\) is also a finite constant depending on the menu. Thus for any arbitrarily large prescribed constant \(C>0\), choose the finite menu in (5) large enough that both colors \(e=0,1\) each provide at least \(C Z/\log Z\) such primes for every sufficiently large \(Z\). Discarding all \(p\le\sqrt Z\) costs \(o(Z/\log Z)\), so the same assertion holds after taking a slightly larger menu to ensure a strict margin. The two selected banks are necessarily disjoint by color.

### 6.2. Exact relative-depth construction and sharp upper bound

Choose exactly \(M=\lfloor C Z/\log Z\rfloor\) primes from each of the two supplies (6), with all \(p>\sqrt Z\), and denote their union by \(\mathcal P\). Their odd tame parts \(u_p\) all divide the odd integer
\[
           L_Z=\operatorname{lcm}\{a\le Z:a\text{ positive odd integer}\}.
\]
Because \(p>\sqrt Z\) each selected \(p\) has \(v_p(L_Z)\le1\). Set
\[
             n=L_Z \prod_{p\in\mathcal P}
                            p^{k_p-v_p(L_Z)},\qquad
       k_p=\begin{cases}k_-&p\text{ selected from color }0,\\
                         k_+&p\text{ selected from color }1.\end{cases}
\]
The exponents are all nonnegative. This integer \(n\) is odd, divisible by every \(u_p\), and \(v_p(n)=k_p\) at every selected prime. For color 0 it is divisible by \(d_p=u_p\), and for color 1 it is an odd multiple of \(d_p/2=u_p\). LTE, with no assumption about \(s_p\), gives the exact two-sign relative depths
\[
                 v_p(2^n\pm1)=s_p+k_p
\]
with minus sign for color 0 and plus sign for color 1. The same construction allows independent prescribed \(k_p\ge1\) on the respective banks, not just the constant two values used in (4), and the common modulus \(2n\prod_{p\in\mathcal P}p\) preserves all these valuations.

The Chebyshev prime-number estimate \(\log L_Z\le\psi(Z)=(1+o(1))Z\) follows from the PNT. Every selected prime is at most \(O_{\mathcal L}(Z)\), so its logarithm is at most \(\log Z+O_{\mathcal L}(1)\). Thus
\[
                 \log n\le (1+C(k_-+k_+)+o(1))Z .
\]
For any fixed \(C>0\) and \(\epsilon>0\), take \(Z=(1-\epsilon)\log N/[1+C(k_-+k_+)]\), which tends to infinity. The bound makes \(n\le N\) for all sufficiently large \(N\), and gives both bank counts at least
\[
 \left(\frac{(1-\epsilon)C}{1+C(k_-+k_+)}-o(1)\right)
                     \frac{\log N}{\log\log N}.
\]
Let \(\epsilon\) tend to zero and \(C\) increase, fixing the corresponding finite menu first in each lower-bound argument. This proves a lower limit of \(1/(k_-+k_+)\) in (4).

For the upper bound, at any odd prime \(p\) which divides \(n\) and one of \(2^n-1,2^n+1\), LTE gives \(v_p(2^n\pm1)=s_p+v_p(n)\) for whichever sign is divisible by \(p\) (for the plus sign the exponent is an odd multiple of \(d_p/2\), necessarily \(d_p\) even). Thus the two counted sets in (4) consist of distinct odd primes whose exact valuations in \(n\) are \(k_-\) and \(k_+\) respectively. If each count is at least \(M\), the two sets alone contribute at least
\[
             (k_-+k_+)\sum_{j=1}^M\log p_j
            \ge(k_-+k_+)(1-o(1))M\log M
\]
to \(\log n\), where \(p_j\) is the \(j\)-th prime number in increasing order (with no ordinariness restriction). Explicitly \(p_j\ge j+1\), and Stirling's estimate for \(\log(M!)\) suffices. Since \(n\le N\), rearranging gives \(M\le(1/(k_-+k_+)+o(1))\log N/\log\log N\). The trivial case of bounded \(M\) satisfies the same bound. This proves (4).

The restriction \(p\mid n\) is essential to this optimality claim; no corresponding upper bound is asserted for all possible square owners of the two exponentially large values. In particular (4) does not concern good squarefree rows. The original ordinary-depth assertion in §§1–5 is still conditional on its named density input; this unconditional theorem concerns excess over possibly larger native depths.


## 7. Sparse tame least common multiples and sharp ordinary absolute-depth asymptotics

The following independent elementary observation simplifies the lower bound in §6 and strengthens the named-input ordinary result in §§1–5 to a sharp asymptotic. The least-common-multiple estimate itself is unconditional.

Put
\[
 \Lambda(X)=\operatorname{lcm}\{p-1:p\le X,\ p\text{ prime}\}.
\]
Then
\[
                       \log\Lambda(X)
                  \ll \frac{X(1+\log\log X)}{\log X}=o(X).       \tag{7}
\]
In particular the least common multiple of any collection of odd parts of orders \(d_p\) with \(p\le X\) has sublinear logarithmic height.

To prove (7), separate prime powers \(q^a\), \(a\ge2\), which may divide \(\Lambda(X)\). Their total possible contribution is bounded by
\[
       \sum_{2\le a\le\log_2 X}\ \sum_{q\le X^{1/a}}\log q
       \ll \sqrt X+X^{1/3}\log X=o(X)
\]
by the Chebyshev estimate, and in fact is smaller than the right side of (7). For the exponent-one contributions from primes \(q\le X/(\log X)^2\) the same estimate gives \(O(X/(\log X)^2)\). Each remaining prime \(q>X/(\log X)^2\) dividing some \(p-1\), \(p\le X\) prime, yields \(p=j q+1\) for a positive integer \(j\le(\log X)^2\). Apply the uniform two-linear-form Selberg pair bound proved in [Simultaneous native prime cutoffs across all dyadic colors, §5](dyadic-all-color-native-prime-cutoffs.md) to \(r=q\), \(m=j\), \(T=X/j\). It bounds each count by
\[
 \ll \frac{X}{j(\log X)^2}
              \prod_{\substack{\ell\mid j\\\ell>2}}\frac{\ell-1}{\ell-2}
       + X^{1/10}(1+\log X)^5,
\]
uniformly in this range since \(\log(X/j)\asymp\log X\); the odd \(j\) case costs at most the prime \(q=2\), irrelevant here. The weighted singular-factor sum satisfies
\[
 \sum_{j\le J}\frac1j\prod_{\substack{\ell\mid j\\\ell>2}}
                          \frac{\ell-1}{\ell-2}
 \ll 1+\log J.
\]
Indeed expand the product as \(\sum_{d\mid j}u(d)\), with \(u\) multiplicative supported on squarefree odd integers, \(u(\ell)=1/(\ell-2)\), then sum over divisors using \(\sum_d u(d)/d<\infty\). Taking \(J=(\log X)^2\) yields \(O(X(1+\log\log X)/(\log X)^2)\) possible pairs, and hence at most that many distinct large primes \(q\). Their total logarithmic weight is bounded by this count times \(\log X\); the polylogarithmically many error bounds are negligible. This proves (7), using no order-density or Wieferich result.

### 7.1. Sharp ordinary absolute-depth result under the named input

For fixed \(h_-,h_+\ge2\), define
\[
 \begin{split}
 O_-(n;h_-)&=\#\{p\mid n:p\text{ odd ordinary prime},
                             \ v_p(2^n-1)=h_-\},\\
 O_+(n;h_+)&=\#\{p\mid n:p\text{ odd ordinary prime},
                             \ v_p(2^n+1)=h_+\}.
 \end{split}
\]
Then, under the same named input (A) as in §1 (no GRH),
\[
 \max_{1\le n\le N}\min\{O_-(n;h_-),O_+(n;h_+)\}
         \sim \frac{1}{h_-+h_+-2}\frac{\log N}{\log\log N}.      \tag{8}
\]

Indeed §3 supplies, for every sufficiently large \(X\), two distinct colors \(e_-<e_+\) each with \(M=\lfloor c\pi(X)\rfloor\) ordinary primes in \((\sqrt X,X]\), for a fixed \(c>0\) depending only on the margin in (A) (e.g. \(c=1/4000\) under the cited Ogarko numerical bound). Use exactly \(M\) primes per sign and (2), assigning all depths \(h_-\) on the lower bank and \(h_+\) on the upper bank. Its tame odd least common multiple divides \(\Lambda(X)\); the two-power exponent stays bounded because the two chosen colors are among a fixed finite menu. Consequently, with (7) and \(M\sim c X/\log X\),
\[
 \log n
 \le O(1)+\log\Lambda(X)+(h_-+h_+-2)M\log X
 \le \big(c(h_-+h_+-2)+o(1)\big)X .
\]
For any fixed \(\epsilon>0\) take \(X=(1-\epsilon)\log N/[c(h_-+h_+-2)]\). The bound gives \(n\le N\) for all sufficiently large \(N\), with both bank counts at least
\[
      \left(\frac{1-\epsilon}{h_-+h_+-2}-o(1)\right)
                        \frac{\log N}{\log\log N}.
\]
Letting \(\epsilon\downarrow0\) proves the lower limit in (8). The upper limit follows from the last argument of §6: the two sign banks are disjoint, and ordinariness gives \(v_p(n)=h_\pm-1\) at their selected primes by LTE. Thus \(M\) primes on each side force \(\log n\ge(h_-+h_+-2)M(1-o(1))\log M\). This proves (8). In particular exact absolute depth 2 in both signs has the sharp coefficient \(1/2\), under the named ordinary-density input, for the primes dividing the exponent.

### 7.2. Alternative elementary proof of the unconditional relative theorem

The same sparse least-common-multiple estimate also proves (4) directly, without the finite odd Kummer supply of §6. Choose any fixed \(0<c<1/4\), then pick \(M=\lfloor c\pi(X)\rfloor\) primes \(p>\sqrt X\) in each of the residue classes \(p\equiv7,3\bmod8\), which have colors 0 and 1. Existence follows just from the PNT in those fixed progressions. No ordinariness is required. Use the formula of §4 with \(h_p-1\) replaced by the fixed positive excess \(k_-\) or \(k_+\); all corrections are nonnegative because \(p^2>X\). LTE gives exact depth \(s_p+k_\pm\) in the corresponding sign, as before. The tame odd least common multiple divides \(\Lambda(X)\), so now
\[
 \log n\le \log\Lambda(X)+(k_-+k_+)M\log X
         \le \big(c(k_-+k_+)+o(1)\big)X.
\]
The choice \(X=(1-\epsilon)\log N/[c(k_-+k_+)]\) gives the lower limit \(1/(k_-+k_+)\) exactly as above. Combined with the upper bound in §6, this is an independent proof of (4). Both proofs emphasize different aspects: §6 gives arbitrarily rich supplies of small tame odd order parts relative to a prescribed tame height; (7) exploits the sparsity of large prime factors in the least common multiple of all shifted primes.

In both (4) and (8) the upper bound is deliberately restricted to selected prime divisors of the exponent. No upper bound is claimed for all square owners of the dyadic values, and neither theorem proves squarefree infinitude.


### 7.3. Any fixed finite set of dyadic colors, unconditionally

Let \(\mathcal E\) be any nonempty finite set of nonnegative integers. On the common **odd** positive exponent \(n\), put
\[
 F_0(n)=2^n-1,\qquad
 F_e(n)=2^{2^{e-1}n}+1\quad(e\ge1).
\]
For each \(e\in\mathcal E\) prescribe a positive excess \(k_e\), and count
\[
 A_e(n;k_e)=\#\{p\mid n:p\text{ odd prime},
                              \ v_p(F_e(n))=s_p+k_e\}.
\]
Then unconditionally the sharp simultaneous asymptotic is
\[
 \max_{\substack{1\le n\le N\\ n\ {\rm odd}}}
                 \min_{e\in\mathcal E} A_e(n;k_e)
 \ \sim\ \frac{1}{\sum_{e\in\mathcal E}k_e}
                       \frac{\log N}{\log\log N}.                \tag{9}
\]
For odd \(n\), the odd primes dividing \(F_e(n)\) have exactly color \(e\): for \(e=0\) this follows from \(d_p\mid n\); for \(e\ge1\) divisibility of \(2^{2^{e-1}n}+1\) means that the exponent is an odd multiple of \(d_p/2\), hence \(v_2(d_p)=e\) and \(u_p\mid n\). Conversely these order conditions ensure the divisibility. Thus the sets for distinct colors are disjoint, and LTE gives \(v_p(F_e(n))=s_p+v_p(n)\) in each.

Each fixed color has a positive unconditional density in (1). Choose \(c>0\) smaller than the least of these finitely many densities, and for every large \(X\) select \(M=\lfloor c\pi(X)\rfloor\) primes \(p>\sqrt X\) of each color. With \(L=\operatorname{lcm}_p u_p\), the odd integer
\[
                  n=L\prod_{p}p^{\,k_{e_p}-v_p(L)}
\]
has the prescribed exact excess at all selected primes, since \(v_p(L)\le1\) and it contains every odd order part. By (7),
\[
        \log n\le\log\Lambda(X)+M\left(\sum_{e\in\mathcal E}k_e\right)\log X
             \le\left(c\sum_{e\in\mathcal E}k_e+o(1)\right)X.
\]
As before choosing \(X=(1-\epsilon)\log N/[c\sum k_e]\) proves the lower limit of (9). Conversely \(M\) counted distinct primes in every color contribute at least \((\sum_e k_e)(1-o(1))M\log M\) to \(\log n\), by the exact valuations and distinct color sets. This proves the upper limit and (9). The arbitrary finite menu is fixed before \(N\) grows; no uniform assertion for a growing menu size is used. This is still a bank of square owners restricted to primes dividing an exponent, not a squarefree-row statement.


## 8. Unconditional sharp banks in a growing collection of colors

The fixed-menu statement (9) also admits a genuinely growing menu without GRH. For example, put
\[
 H(N)=\max\left(1,\left\lfloor \tfrac14\log_2\log\log N\right\rfloor-2\right)
\]
for sufficiently large \(N\), and use the colors \(0\le e\le H(N)\) and their values \(F_e(n)\) from §7.3. For every fixed excess \(k\ge1\), unconditionally
\[
 \max_{\substack{1\le n\le N\\n\text{ odd}}}
          \min_{0\le e\le H(N)} A_e(n;k)
  \ \sim\ \frac{1}{k(H(N)+1)}\frac{\log N}{\log\log N}.          \tag{10}
\]
Here \(n\) is the common odd exponent parameter. The lower-bound construction may additionally ensure that all the actual exponents \(2^{e-1}n\), \(1\le e\le H(N)\), are at most \(N\). As before \(A_e\) concerns primes dividing \(n\) and exact excess over each prime's own native depth, not absolute ordinariness. This proof uses the classical effective **unconditional** Chebotarev theorem including its exceptional-zero term, rather than a uniformity assumption on the finite color densities in (1).

### 8.1. Uniform supply of primes of color \(e\) up to logarithmic height

For \(e\ge2\), let \(m=e+2\) and consider the Galois field
\[
             J_e=\mathbb Q(\zeta_{2^m},2^{1/4}).
\]
It has degree \(D_e=2^m\): the cyclotomic field of degree \(2^{m-1}\) already contains \(\sqrt2\) but not the real fourth root of 2 (a nonnormal pure quartic field cannot lie in an abelian extension), so adjoining that fourth root is a quadratic extension. Its absolute discriminant \(\Delta_e\) satisfies
\[
 \log\Delta_e\ll m2^m,\qquad
                  \Delta_e^{1/D_e}\ll 2^m.                     \tag{11}
\]
To verify this, the quadratic extension is generated by an integral root of \(T^2-\sqrt2\), so its relative discriminant divides the ideal \((4\sqrt2)\) in the cyclotomic base (the polynomial discriminant). For that base the discriminant is \(2^{(m-1)2^{m-1}}\). Taking absolute norms and using the standard tower discriminant identity gives
\[
  \frac{\log\Delta_e}{D_e}
  \le (m-1)\log2+\tfrac12\log(4\sqrt2),
\]
which proves (11), uniformly in \(e\).

As in §2, elements of \(\operatorname{Gal}(J_e/\mathbb Q)\) have a cyclotomic unit coordinate \(u\bmod2^m\) and a radical translation \(x\bmod4\) on \(2^{1/4}\), with \(x\) even exactly when \(u\equiv1,7\bmod8\). The group law follows the affine formula and the degree guarantees both permitted values of \(x\) per \(u\). Use the specific element
\[
                     u=1+2^{e+1}\bmod2^{e+2},\qquad x=2\bmod4.
\]
It is a singleton conjugacy class: upon conjugating by a unit \(v\) and a translation \(y\), the radical coordinate becomes \(v x+(1-u)y\bmod4\), equal to 2 since \(v\) is odd and \(u\equiv1\bmod4\); the unit coordinate stays fixed. The conjugacy class is allowed since \(u\equiv1\bmod8\) for \(e\ge2\).

Every prime \(p\) with this Frobenius has \(v_2(p-1)=e+1\), because of the cyclotomic coordinate. The radical coordinate \(x=2\) implies \(2^{(p-1)/4}\equiv-1\bmod p\): the fourth root's Frobenius acts by multiplication by \(-1\). In particular 2 is a quadratic residue but not a fourth-power residue, and the \(2\)-part of its residual index is exactly 2. Its order color is therefore \(e\).

The [Lagarias–Odlyzko effective Chebotarev theorem, Theorem 1.3, equations (1.5)–(1.7), together with the quoted Stark bound Theorem 1.4, equation (1.8)](https://aareyanmanzoor.github.io/assets/articles/lagarias-odlyzko.pdf) is unconditional and uniform in degree and discriminant. For a normal field of degree \(D>1\) over \(\mathbb Q\), absolute discriminant \(\Delta\), and a singleton conjugacy class, once \(\log X\ge10D(\log\Delta)^2\), it bounds the discrepancy from \(\operatorname{li}(X)/D\) by
\[
 \frac{\operatorname{li}(X^\beta)}{D}
       +O\left(X\exp(-c\sqrt{\log X/D})\right).
\]
The first term is present only for its possible real exceptional zero \(\beta\). The bound quoted there from Stark for normal \(L/\mathbb Q\) gives
\[
 \beta <\max\{1-(4\log\Delta)^{-1},
                       1-(c'\Delta^{1/D})^{-1}\}
\]
with an absolute positive \(c'\); the implied error constants above are absolute as well.

Take any fixed \(0<a<1/3\), and \(2\le e\le a\log_2\log X\). Then \(D_e\ll(\log X)^a\), and (11) gives
\[
     D_e(\log\Delta_e)^2
        \ll(\log X)^{3a}(\log\log X)^2=o(\log X).
\]
Thus the threshold in the effective theorem holds uniformly. Also, if its exceptional zero exists, (11) and the cited bound give \(1-\beta\gg1/(m2^m)\). Consequently both the exceptional-zero error and the other Chebotarev error are negligible relative to \(X/(D_e\log X)\), uniformly in the range: the exceptional term has an exponential suppression at least \(\exp(-c(\log X)^{1-a}/\log\log X)\), and the other error has \(\exp(-c(\log X)^{(1-a)/2})\). It follows that these particular singleton classes supply at least \(X/(8\cdot 2^e\log X)\) primes of color \(e\) for all sufficiently large \(X\), uniformly \(2\le e\le a\log_2\log X\). For \(e=0,1\) one may instead use the fixed congruence classes \(p\equiv7,3\bmod8\).

After discarding all primes at most \(\sqrt X\), the lower bound still holds with, for example, the uniform fixed constant \(c_0=1/20\) in
\[
   \#\{ \sqrt X<p\le X : p\in\mathcal C_e\}
               \ \ge\ c_0\,\frac{X}{2^e\log X}
          \quad(0\le e\le a\log_2\log X),                        \tag{12}
\]
because throughout the range the main term is \(\gg X/(\log X)^{1+a}\) and the discarded count is at most \(\sqrt X\). This is a uniform lower bound only; no full exact density estimate for varying \(e\) has been assumed.

### 8.2. Growing-menu size and the optimal coefficient

Fix \(\epsilon\in(0,1)\) and the integer \(k\ge1\), and let \(H=H(N)\) be as above. Take \(a=1/4\), \(c_0=1/20\) and set
\[
              X=\frac{(1-\epsilon)2^H\log N}
                         {c_0 k(H+1)},\qquad
 M=\left\lfloor c_0\frac{X}{2^H\log X}\right\rfloor .
\]
As \(N\to\infty\), \(\log X=\log\log N+O(\log\log\log N)\), and the definition with the fixed subtraction of 2 ensures \(H\le a\log_2\log X\) for all sufficiently large \(N\). By (12) there are at least \(M\) primes \(p>\sqrt X\) of each color \(0,\ldots,H\) up to \(X\). Choose exactly \(M\) in each color. The total number selected is \((H+1)M\), with no overlap between colors.

With \(u_p\) the odd order parts and \(L=\operatorname{lcm}_p u_p\), form the odd integer \(n=L\prod_p p^{k-v_p(L)}\) as in §7.3. Because \(p>\sqrt X\), every exponent is nonnegative; exact relative depth \(s_p+k\) holds in the corresponding limb \(F_e(n)\). The tame height satisfies (7), so
\[
 \log n\le\log\Lambda(X)+k(H+1)M\log X
       \le O\left(\frac{X\log\log X}{\log X}\right)
                            +(1-\epsilon)\log N.
\]
The first term is \(o(\log N)\): its ratio to \(c_0 k(H+1)X/2^H\) is \(O(2^H\log\log X/[(H+1)\log X])=o(1)\), since \(2^H\ll(\log X)^{1/4}\) and \(H+1\asymp\log\log X\). Hence \(n\le N^{1-\epsilon/2}\) for all sufficiently large \(N\), which also makes \(2^{H-1}n\le N\). The bank count satisfies
\[
             M=(1-\epsilon+o(1))
                    \frac{\log N}{k(H+1)\log\log N}.
\]
Let \(\epsilon\downarrow0\) after taking the lower limit. The upper bound follows from the distinct color sets: if every bank contains at least \(M'\) counted primes, then there are at least \(T=(H+1)M'\) distinct prime divisors of \(n\) of exact valuation \(k\), and
\(\log n\ge k\sum_{j=1}^{T}\log p_j\ge k(1-o(1))T\log T\). This implies \(T\le(1+o(1))\log N/(k\log\log N)\), uniformly also when \(T\) is small, giving the upper bound in (10). Thus (10) is sharp even as the number of colors grows to infinity in this explicit range. All error controls above are unconditional, and no assertion is made for substantially faster-growing color menus or for unrestricted square owners not dividing \(n\).
