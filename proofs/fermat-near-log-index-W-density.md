# Near-logarithmic low-index density cutoff by abelian-subgroup split-prime sieve

*AI-assisted partial result, 23 December 2026. Extends the earlier [fixed logarithmic-power index theorem](fermat-low-index-W-density.md), and uses the weighted split sieve of its separately conditional GRH extension with a classical common-exception modification. The following sharper near-logarithmic cutoff is unconditional and concerns actual order fibers. The method treats possible exceptional Hecke characters consistently across the Selberg sieve denominators. No surviving arbitrary high-index Wieferich owner is excluded.*

**Theorem.** Fix \(s\ge0\). Put, for large odd \(d\),
\[
 B(d)=\log d\exp\!\left(-64\sqrt{\log\log d\,\log_3 d}\right).
\]
For any \(T\) sufficiently large and all \(X\ge1\), the number of positive odd \(m\le X\) divisible by some odd \(d>T\) for which there is a prime \(p=1+2^{s+1}kd\) of exact order \(2^{s+1}d\) and index \(k\le B(d)\) is
\[
                    O_s\bigl(X(\log\log T)^{-3}\bigr).
\]
All the positive-natural-density avoidance and residual high-index Behrend conclusions from the published low-index note continue to hold with this near-logarithmic cutoff. No surviving higher-index Wieferich owner is eliminated.

## 1. Parameters and uniform split-count family

On one rank block \(y<d\le y^2\), put
\[
 L=\log\log y,\quad g=64\sqrt{L\log L},\quad K_y=2e^{L-g},
 \quad R=\exp(e^{g/4}),\quad z=R^\theta ,
\]
where \(\theta>0\) is sufficiently small and fixed. Eventually \(g=o(L)\), \(g\gg\log L\). The cutoff at every \(d\) in this block is at most \(K_y\). Throughout \(y\le Z\le y^2\), \(k\le K_y\), \(A=2^{s+1}k\). Let \(K=\mathbb Q(\zeta_A)\), \(F_A=K(2^{1/k})\). For each squarefree \(e\le R^2\) coprime \(A\), set \(F_{Ae}=F_A(\zeta_e)\). Since \(e\) is coprime to \(A\), the field \(\mathbb Q(\zeta_e)\) and \(F_A\) are linearly disjoint by the disjoint finite ramification sets and Minkowski. Thus
\[
 [F_{Ae}:\mathbb Q]=n_A\varphi(e),\quad
 n_A=[F_A:\mathbb Q]\ge k\varphi(k)/2.
\]
The lower degree is as in the earlier published proof via the contained field \(\mathbb Q(\zeta_k,2^{1/k})\). Since \(R=y^{o(1)}\), \(p=1+Ad\) for \(Z<d\le2Z\) is larger than \(2Ae\). Complete splitting in \(F_A\) together with \(e\mid d\) is exactly complete splitting in \(F_{Ae}\) in this interval. Every actual prime of the designated exact order splits in \(F_A\).

For effective Chebotarev, use the abelian subgroup \(\operatorname{Gal}(F_{Ae}/K)\); this is abelian since the two constituent extensions, cyclotomic and Kummer over \(K\supset\mu_k\), are abelian. Write \(Q_e\) for the largest norm of a finite conductor of its characters. Uniformly for squarefree \(e\) coprime \(A\) (including products of two sieve denominators, and pairwise composita below),
\[
 \log Q_e\ll n_K\log(2ke),\qquad n_K=[K:\mathbb Q]\le A.
 \tag{A}
\]
Here are the local conductor details. At a rational prime \(\ell\mid2k\), the cyclotomic factor from \(e\) is relatively unramified, since \((e,A)=1\). The image under local reciprocity of the local units in the Kummer cyclic factor has exponent dividing \(k\); the image in the other factor is trivial. Let \(K_v\) be the local base, ramification index \(e_v\) over \(\mathbb Q_\ell\). On units \(U_m\) with \(m=\lfloor e_v/(\ell-1)\rfloor+1\), the local logarithm/exp identify \(U_m\) with the additive maximal-ideal power of exponent \(m\). Therefore \(U_{m+e_v v_\ell(k)}\subset U_m^k\): divide its logarithm by \(k\) and exponentiate. These \(k\)-th power local units are killed by reciprocity in the joint extension, so the conductor exponent is at most \(m+e_v v_\ell(k)\le e_v(2+v_\ell(k))\). Summing over the places above \(\ell\), their norm-conductor logarithms contribute at most \(n_K(2+v_\ell(k))\log\ell\). At primes \(\ell\mid e\), the Kummer factor and base are unramified and the other extension only tamely ramified (its ramified part comes from \(\zeta_\ell\), degree \(\ell-1\)), so each local conductor exponent is at most one. Elsewhere all factors are unramified. Summing all these bounds proves (A); the archimedean part is irrelevant to the finite conductor norm.

Consequently, choose a fixed sufficiently large constant \(C_s\) such that
\[
 \log M=C_s k\bigl(\log(2k)+4\log R\bigr)
\]
is an upper bound for \(\log(D_K Q_e n_K^{n_K}3^{n_K})\) for all \(e\le R^4\) squarefree and coprime \(A\). Indeed \(D_K\le A^{\varphi(A)}\), and (A) and this cyclotomic bound give the assertion. The value \(M\) may be increased by an absolute factor if needed to ensure \(M\ge\exp(2)\). We have
\[
 \log M\ll_s e^{L-3g/4},\qquad
 \frac{\log Z}{\log M}\gg_s e^{3g/4},\qquad
 \sqrt{\frac{\log Z}{n_K}}\gg_s e^{g/2}.
 \tag{B}
\]
These estimates use \(k\le2e^{L-g}\), \(g\gg\log L\), and \(Z\ge y\).

Apply Thorner--Zaman 2019 Theorem 1.4 with the stated abelian subgroup and base \(K\), as in the earlier paper (the primary statement is at https://msp.org/ant/2019/13-5/ant-v13-n5-p02-s.pdf, lines295–341). Its threshold \(x\ge(D_K Q_e n_K^{n_K})^{c_2}\) is met for \(x\ge AZ\) by (B). Its relative error is \(O_s(\exp(-c_s e^{g/2}))\), uniformly across all the sieve denominators. In the sole trivial-field case \(F_{Ae}=\mathbb Q\) (\(s=0,k=e=1\)), use the classical effective prime number theorem with error \(O(xe^{-c\sqrt{\log x}})\), stronger than the required error; no exceptional character occurs.

We must handle possible exceptional characters consistently, rather than multiply an upper prime bound by signed Selberg coefficients. Define a common near-one zero threshold
\[
                1-\delta_0,\qquad \delta_0=c_0/\log M
\]
with a fixed absolute positive \(c_0\) small enough, less than \(1/8\) and a small fraction of the zero-region constant \(c_4\) in Thorner--Zaman Theorem 3.1. There is **at most one real primitive Hecke character \(\chi\) of \(K\)** among all the character lists for \(F_{Ae}/K\), \(e\le R^2\), with a zero \(\beta>1-\delta_0\). Indeed any two such characters occur simultaneously in \(F_{A\operatorname{lcm}(e_1,e_2)}/K\), which is abelian and whose conductor base parameter is bounded by \(M\) by (A). Theorem 3.1 of the same paper (lines1121–1132) gives a zero-free region containing at most one real simple exceptional zero for the whole abelian extension; by \(\log M\ge\log(D_KQ n_K^{n_K}3^{n_K})\) and the definition with a smaller \(c_0\), both putative zeros lie in that region. Thus the common exceptional character and zero are unique if they exist. If a field-specific exceptional zero is not this common one, it has gap at least \(\delta_0\) and its unwanted interval term is at most \(\Lambda(AZ)^{-\delta_0}\), negligible in the uniform error by (B), by the derivative \(x^{\beta-1}/\log x\) of \(\operatorname{Li}(x^\beta)\). Conversely, if the common \(\chi\) belongs to the character list of a given subextension, its sufficiently close zero falls in that extension's exceptional interval and is the exception in Theorem 1.4.

It follows that the exact split-prime count in \(AZ+1<p\le2AZ+1\) with \(e\mid d\) has the common formula
\[
 P_e=\frac1{n_A\varphi(e)}
          [\Lambda-\mathbf1_{\chi\text{ factors through }F_{Ae}/K}\Lambda_\beta]
        + O_s\bigl(Z\exp(-c_s e^{g/2})\bigr),
 \tag{C}
\]
where \(\Lambda=\operatorname{Li}(2AZ+1)-\operatorname{Li}(AZ+1)\) and \(\Lambda_\beta\) is the corresponding \(\operatorname{Li}(x^\beta)\) difference, zero when there is no common exception. Endpoint differences of the individual errors are harmless, and factors \(A\le O_s(e^L)\) are absorbed by decreasing \(c_s\). We have \(0\le\Lambda_\beta\le\Lambda\) for large endpoints: the derivative of \(\operatorname{Li}(x^\beta)\) with respect to \(x\) is \(x^{\beta-1}/\log x\), at most \(1/\log x\). Identity Frobenius has exceptional sign \(+1\).

## 2. Weighted split sieve with common exceptional distribution

Take the finite common compositum \(\widetilde F\) of all the \(F_{Ae}\) used above, and the uniform probability measure on \(G=\operatorname{Gal}(\widetilde F/\mathbb Q)\). These are finite algebraic definitions; no analytic estimate for this enormous compositum is needed. Let \(H_e\subset G\) be the subgroup fixing \(F_{Ae}\); all these lie in \(H=\operatorname{Gal}(\widetilde F/K)\). A common near-one character \(\chi\), if present, is inflated to a real character on \(H\) (the extension over \(K\) is abelian). Its subgroup average over \(H_e\) is one if it factors through \(F_{Ae}/K\), and zero otherwise. We may set it arbitrarily outside \(H\), since all relevant events lie in \(H\). Thus the main term of (C) is exactly
\[
            \mathbb E_G\bigl[{\bf1}_{H_e}
                                  (\Lambda-\Lambda_\beta\chi)\bigr].
\]
Moreover \(H_e\cap H_f=H_{[e,f]}\). This lets us control the *whole* signed Selberg sum, not individual signs.

Fix \(1/2\le t<1\), later varying with \(y\). Independently select each odd prime \(\ell\le z,\ell\nmid A\) with probability \(1-t\). For fixed selections, impose the sieve conditions \(d\not\equiv0\bmod\ell\) at selected primes in the sequence of primes split in \(F_A\), parametrized by \(d\). The pure local density conditional on \(H_1\) is multiplicative \(g(\ell)=1/(\ell-1)\), by the exact field degrees. Use usual Selberg quadratic weights \(\lambda_e\) with support \(e\le R\), as in the unconditional published proof. They satisfy \(\lambda_1=1\), \(|\lambda_e|\le e\), and the unexceptional main sum is
\[
          \frac{\Lambda}{n_A}\,\frac1{G(R)},\quad
          G(R)=\sum_{e\le R}\prod_{\ell\mid e}
                                         \frac{g(\ell)}{1-g(\ell)},
\]
with squarefree selected support. By (C), the actual main quadratic sum equals
\[
  \mathbb E_G\left[
       \left(\sum_e\lambda_e{\bf1}_{H_e}\right)^2
       (\Lambda-\Lambda_\beta\chi)\right]
   \le 2\Lambda\,\mathbb E_G
       \left[\left(\sum_e\lambda_e{\bf1}_{H_e}\right)^2\right],
\]
because the integrand square vanishes outside \(H_1\subset H\), where \(\chi\) is real with value \(\pm1\), and \(0\le\Lambda_\beta\le\Lambda\). Hence it is at most twice the unexceptional main. The total quadratic error is
\(O_s(R^4 Z\exp(-c_s e^{g/2}))\), negligible by \(R=\exp(e^{g/4})\). As usual, \(G(R)\) captures at least half the Euler mass by a Markov bound on the product mean log modulus \(O(\log z)<\frac12\log R\). This gives the selected sieve upper count
\[
             \ll\frac{\Lambda}{n_A}
                    \prod_{\ell\ {\rm selected}}(1-1/(\ell-1))
                  + O_s(Z\exp(-c_s' e^{g/2})).
\]

The probability of avoiding the selected divisors of \(d\) is at least \(t^{\Omega(d)}\). Averaging the upper count over selections, the expected Euler product is \(\prod_{3\le\ell\le z,\ell\nmid A}(1-(1-t)/(\ell-1))\). Mertens and the absolute second-order correction give \(\ll(\log z)^{t-1}\) uniformly for \(t\in[1/2,1)\); the omitted factors at primes dividing \(A\) cost at most \(O(A/\varphi(A))\) exactly as in the earlier conditional GRH split-sieve proof. Since \(\Lambda/n_A\ll_s Z/(\varphi(k)\log Z)\), this yields
\[
 \sum_{\substack{Z<d\le2Z\\
    p=1+Ad\ {\rm prime,\ ord}_p(2)=2^{s+1}d}}
        t^{\Omega(d)}
 \ll_s \frac{Z}{\log Z}\frac{k}{\varphi(k)^2}
                         \exp((t-1)g/4).
 \tag{D}
\]
The error is absorbed because \(k=Z^{o(1)}\) and the displayed scale is at least \(Z\exp(-O(L+g))\). All constants can be taken uniform in the indicated \(t\) range.

## 3. Uniform natural-density block bound

Dyadic summation in \(d\) gives the harmonic sum on \(y<d\le y^2\) bounded by
\[
             \ll_s \frac{k}{\varphi(k)^2}\exp((t-1)g/4),
\]
and the weighted count in \(y<d\le Z_0\le y^2\) bounded by the right side of (D) with \(Z=Z_0\), \(\log Z\) replaced by the comparable \(\log y\). Since \(\sum_{k\le K_y}k/\varphi(k)^2\ll\log(2K_y)\ll L\), their sums over \(k\) carry only this factor \(L\).

Set \(\epsilon=g/(4L)=o(1)\), \(\alpha=1+\epsilon/4\), \(t=1/(1+\epsilon)\). In the uniform finite-\(X\) multiples proof from the published note, the high-\(\Omega_Y\) bound remains valid uniformly for this \(\alpha\) because its positive divisor expansion and Euler product estimates are uniform in \(1\le\alpha\le3/2\). It gives
\[
             O(X\exp(-Q(\alpha)L)),
             \qquad Q(\alpha)\ge\epsilon^2/48,
\]
where \(Q(1+x)\ge x^2/(2(1+x))\) by integration. The low-\(\Omega\) bound has the same two cases \(X\ge y^3\) and \(y\le X<y^3\); in the former use the one-form uniform estimate for \(h\le X/d\), in the latter reverse sums and use the uniform harmonic Euler bound on \(h\le y^2\). These previous estimates are uniform for \(t\in[1/2,1)\) by the same random sieve factors. Combining with (D) and its harmonic/prefix forms gives
\[
              \ll_s X L
                   \exp\bigl((t-1)(L+g/4)-\alpha\log t\, L\bigr).
\]
The exponent divided by \(L\) equals
\(-\epsilon+(1+\epsilon/4)\log(1+\epsilon)\le-\epsilon^2/8\) for small enough \(\epsilon>0\), by the alternating series for \(\log(1+\epsilon)\). Thus the low bound is \(O_s(X L^{1-64^2/128})\) and the high bound \(O(X L^{-64^2/768})\), each at most \(O_s(XL^{-5})\) eventually. If \(X<y\), the block count is zero.

Summing over \(y_j=T^{2^j}\), the parameters \(L_j=\log\log T+j\log2\) make the tail sum \(O_s(X\sum_{j\ge0}L_j^{-5})=O_s(X(\log\log T)^{-4})\); in particular the stated weaker power \(-3\) holds. Finite CRT approximation gives natural density existence of the low-index multiples list, positive avoidance of any such sublist of ranks exceeding one, and via finite CRT association/Davenport--Erdős the same high-index Behrend necessary condition as in the published note. This remains a partial result.
