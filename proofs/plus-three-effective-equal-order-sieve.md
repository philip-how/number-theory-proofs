# An effective upper error for the equal-order support of prime-exponent \(2^n+3\)

*AI-assisted proof note. This is an unconditional effective upper bound for the tame support, not a natural-density asymptotic for the actual equal-order primes or a bound on wild square digits.*

Fix a finite scheme of tame ratio gates, such as the discards in the [prime-exponent cutoff](plus-three-prime-exponent-cutoff.md). A gate uses a fixed modulus dividing the common order and a specified residue of the discrete-log ratio; its purpose is to discard primes which could only hit prime rows already removed by low squares. Let \(C_{\mathcal S}\) be the limiting Haar mass for equal orders of \(2,-3\) after the fixed discards. There is an effective \(\delta>0\), depending on the fixed scheme, such that the number of actual primes \(p\le P\) in this support is at most
\[
 \bigl(C_{\mathcal S}+O_{\mathcal S}((\log P)^{-\delta})\bigr)\pi(P).
\]
The same upper estimate holds on fixed proportional intervals, with the error measured in units of \(\pi(P)\). The method is to use a square majorant with small individual splitting fields, rather than applying Chebotarev to the compositum of all tests at once.

## Primary mismatch events

Put \(i_g(p)=(p-1)/\operatorname{ord}_p(g)\). Let \(\mathcal B\) consist of 2, 3 and all prime factors of the fixed gate moduli. For \(\ell\notin\mathcal B\), let \(I_{\ell,r}\) be the indicator that the two residual indices first disagree at \(\ell\)-level \(r\): both are divisible by \(\ell^{r-1}\), while exactly one is divisible by \(\ell^r\). Testing \(\ell^r\mid i_g(p)\) is complete splitting in \(\mathbb Q(\zeta_{\ell^r},g^{1/\ell^r})\); each atom is therefore a finite conjugacy-invariant condition. At a fixed \(\ell\) the atoms are disjoint. Their Haar probabilities are
\[
 \eta_{\ell,r}=2\ell^{\,1-3r}.
\]
Indeed first require \(p\equiv1\bmod\ell^r\), of probability \(1/\varphi(\ell^r)\), then use two independent uniform Kummer coordinates modulo \(\ell^r\). The odd-primary law and its independence over distinct \(\ell\)'s follow as in the cutoff note: over the joint cyclotomic base no nontrivial product \(2^u(-3)^v\) acquires an odd \(\ell\)-th root unless both exponents are divisible by \(\ell\). Otherwise the pure real odd radical lies in an abelian extension despite generating a nonnormal field. This gives the full independent prime-power kernels; over the cyclotomic base kernels at distinct primes have coprime degree. The cyclotomic coordinates outside \(\mathcal B\) are independent of the finite fields for the base tests (their ramification sets are disjoint). Conditioning on the joint cyclotomic action therefore also preserves independence of these atoms from the base tests.

Use a necessary finite base indicator \(J_D\) at the fixed primes \(\ell\in\mathcal B\). Cap the tested depth at \(s_\ell=\lceil2\log D/\log\ell\rceil\), larger than the fixed gate depth, and if the cap is reached do not enforce the conditions using the missing coordinates. The Haar error in these base approximations is \(O_{\mathcal S}(D^{-2})\) by the cap's cyclotomic probability. The field modulus of \(J_D\) is \(D^{O_{\mathcal S}(1)}\).

## Weighted square majorant

Use atoms \(\ell^r\le D\). Form indices \(d=\prod\ell^r\) with at most one atom per prime, write \(I_d\) for their product, and set \(I_1=1\). The support is bounded pointwise by
\[
 J_D T_D^2,\qquad
 T_D=\sum_{d\le D}\mu(\operatorname{rad}d)\,I_d .
\]
In fact on the support none of the tested mismatch atoms occur, so \(T_D=1\); elsewhere the square is nonnegative. Write \(W_0\) for the finite no-atom indicator and \(R=T_D-W_0\), the signed omitted tail of the expansion. Since \(W_0 R=0\),
\[
 \mathbb E(J_D T_D^2)=\mathbb E(J_D W_0)+\mathbb E(J_D R^2).
\]
The first expectation differs from \(C_{\mathcal S}\) by \(O_{\mathcal S,\sigma}(D^{-\sigma})\) for every fixed \(0<\sigma<1\): the total omitted atom probability is bounded by \(D^{-\sigma}\sum_{\ell,r}(\ell^r)^\sigma\eta_{\ell,r}\), which converges. For the second expectation, in an overlapping pair of products the same prime must have the same level, or the pair is zero. Each compatible pair with least common multiple \(m>D\) has probability \(\prod_{\ell^r\parallel m}\eta_{\ell,r}\); there are at most \(3^{\omega(m)}\) assignments for that \(m\). Dropping signs bounds the expectation by
\[
 D^{-\sigma}
 \prod_{\ell\notin\mathcal B}\left(1+3\sum_{r\ge1}
                    \ell^{\sigma r}\eta_{\ell,r}\right)
 \ll_\sigma D^{-\sigma}.
\]
The first-level Euler terms are \(O(\ell^{-2+\sigma})\), ensuring convergence. These are Haar calculations; no assertion about the true large-index tail of individual primes is needed.

## Effective transfer

The expansion of \(T_D^2\) has \(O(D^2)\) pairs. Each exact term \(J_D I_d I_e\) is an event in a field whose modulus is bounded by a fixed power of \(D\), since \(\operatorname{lcm}(d,e)\le D^2\). Use a common splitting field \(\mathbb Q(\zeta_{M},2^{1/M},(-3)^{1/M})\) for the term, with \(M=D^{O_{\mathcal S}(1)}\) and all base constants included. Its degree is at most \(\varphi(M)M^2\). Ramification is confined to primes dividing \(6M\); the local different bound gives \(\log|D_K|\ll [K:\mathbb Q](\log\operatorname{rad}(6M)+\log[K:\mathbb Q])\), also a fixed power of \(D\).

Apply [effective Chebotarev of Lagarias–Odlyzko](https://aareyanmanzoor.github.io/assets/articles/lagarias-odlyzko.pdf) to these normal fields, with \(D=(\log P)^c\) for a sufficiently small effective \(c>0\). The nonexceptional error is stretched exponential in \(\log P\) after summing all pairs and their polynomially many conjugacy classes. By [Stark's theorem](https://geodesic.mathdoc.fr/item/IM_1974__23_142257/), a sufficiently close exceptional zero of a normal field comes from a quadratic subfield. Its fundamental discriminant has absolute value \(\le8\operatorname{rad}(6M)\), hence is \(D^{O_{\mathcal S}(1)}\). The quadratic class number formula and the elementary Dirichlet-series derivative bound \(O(\log^2 |D_E|)\) near 1 give the effective zero gap \(\gg |D_E|^{-1/2}(\log |D_E|)^{-2}\); with \(c\) small the exceptional term is also negligible. The finite families of ramified primes are negligible as well. Thus the actual sum of the finite majorant is its Haar expectation times \(\pi(P)\) plus a smaller error, proving the stated log-power bound. For proportional intervals subtract the **finite majorant counts**, not two one-sided bounds on the exact support.

Finally, an actual prime-row owner \(p\mid2^n+3\) with \(n\nmid\operatorname{ord}_p(2)\) necessarily has equal orders. If \(n\mid\operatorname{ord}_p(2)\), write \(p=\ell n+1\); then \(p\mid(-3)^\ell-1\). For \(n\asymp X\) and \(p\asymp P\), these exceptional primes cost \(O((P/X)^2/\log P)\) by summing the marker heights for \(\ell\ll P/X\). This supplies an effective one-sided tame support input. It does not show that most surviving primes have, or avoid, the requisite square digit.
