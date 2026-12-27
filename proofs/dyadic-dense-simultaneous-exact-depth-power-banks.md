# Simultaneously dense exact-depth ordinary square banks in \(2^n-1\) and \(2^n+1\)

AI-assisted research, 27 December 2026. The order-color density calculation is unconditional. The application uses a precise ordinary-prime lower-density assertion in a recent preprint as a named input, not an independently established theorem in this note. It needs no GRH. It establishes many recurrent bad rows, not squarefree infinitude or a resolution of Erdős #1102.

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
