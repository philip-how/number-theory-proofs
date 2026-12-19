# Quantitative digit screens for actual factorial cofactor residuals

*AI-assisted proof note, 19 December 2026. This quantifies a prior digit method and applies it to actual two-sided cofactor congruences. It does not exclude arbitrary residuals or prove squarefreeness.*

Use the notation \(N=n!/|c|=a b^R\), \(N+s=D y^R\), \(s=\operatorname{sgn}(c)\), fixed \(c\ne0\), and \(R\)-power-free \(a\). A forward residual is \(r_f=D-a k^R\), and a reverse residual is \(r_b=a-D k^R\). Write \(U_p(x)=x/p^{v_p(x)}\). All density statements below refer to integer \(n\) in a dyad \([X,2X]\).

## Two applications

**Growing roughness of the power parameter.** For fixed \(R\ge2\), put
\[
 \beta_R=1-\frac1{R\varphi(R)}
                 \sum_{u\in(\mathbb Z/R\mathbb Z)^\times}\frac1{\gcd(R,u-1)}.
\]
On all but \(o(X)\) rows, the number of integers \(1\le w\le W\) that can serve as parameters of actual pure residuals \(r_f=s w^R\) or \(r_b=-s w^R\), in either direction, is
\[
                    \ll_{c,R}
              W\bigl(\log\min(\sqrt{\log X},W)\bigr)^{-\beta_R+o(1)}
               \qquad\bigl(W\ge W_{\min}(X)\bigr),
\]
where \(W_{\min}(X)\) can be any function tending to infinity and the bound is simultaneous in \(W\) in that range. For \(W\) exceeding a fixed sufficiently large power of \(\log X\), the factor is essentially \((\log\log X)^{-\beta_R}\). The same bound holds if the corresponding Wang-shaped offsets \(s\,2^{R/2}w^R\) and \(-s\,2^{R/2}w^R\) are included when \(8\mid R\). This is a count of allowable parameters, not a heuristic about whether a representation exists. In particular \(\beta_2=3/4\).

**Growing high-precision screens at finitely many fixed primes.** Fix a nonempty finite set of odd primes \(\mathcal P\). Take \(M_p=p^{u_p}\) to be the largest power of \(p\) at most \(\exp(\kappa\sqrt{\log X})\), for sufficiently small constant \(\kappa>0\), and put \(h_p=u_p+1\). Simultaneously for every \(R\) divisible by \(\prod_{p\in\mathcal P}M_p\), the number of rows admitting a forward residual divisible by \(\prod p^{h_p}\), or a reverse residual divisible by \(\prod p^R\), is
\[
                        O_{c,\mathcal P}\!
                        \left(\frac{X}{(\log X)^{|\mathcal P|/2}\prod_{p\in\mathcal P}M_p}\right).
                    \tag{1}
\]
The same bound, with the constant also depending on the specified local classes, holds when the divisibility condition in either direction is replaced by all the conditions
\[
     r/s\equiv q_p\bmod p^{h_p},\quad p\nmid q_p,\quad q_p\ne\pm1 ,
                    \tag{2}
\]
where the integers \(q_p\) are fixed. There is no bound on the size of the residual in (2). The event can include either direction and may choose its representation and depth differently at each row.

## Quantifying the digit method

We use the digit-window identity and carry/CRT argument of [Howe–Huffman–Kohlmeier–Kruer](https://hexagonmath.org/pdf/2611.00310v1), Theorem 1.1 and Sections 2–4. Their stated joint distribution theorem takes the primes, unit depths, and valuation moduli fixed. For the growing ranges above, the useful additions are uniform contraction at arbitrary fixed boundary digits and an explicit contraction for pure valuation characters.

At a prime \(p\), let \(h\ge1\), write \(E=v_p(n!)\), and consider a character \(e(uE/M)\chi(U_p(n!))\) with \(e(x)=\exp(2\pi i x)\). By their Lemma 2.1 it is a linear phase times a unit-modulus digit function \(f(n)\). This function consists of a low-digit factor of period \(p^{h-1}\), the digit-sum phase \(e(\theta s_p(n))\), and the window products \(\chi(G(w_i(n)))\) over all length-\(h\) digit windows. Here \(G(t)=\prod_{1\le j\le t,\ p\nmid j}j\bmod p^h\). If \(\chi\) is trivial then \(\theta=-u/(M(p-1))\) and the window and low-digit factors can be dropped.

Suppose first \(\chi\ne1\). In a free block of \(h\) digits, with arbitrary fixed surrounding digits, let \(z_t\) be the contribution at free value \(t\in[0,p^h)\), including any linear Fourier phase. For \(p\nmid t\), the change \(t-1\mapsto t\) touches just the lowest digit in the block. At a window starting \(j\) positions below this digit, where \(0\le j<h\), the value increases by \(p^j\) with no wrap. At \(j=0\) the factor ratio of \(G\) is \(t\). At \(j>0\), let \(A_j<p^j\) be the integer formed by the \(j\) fixed lower digits of the window. Then its ratio modulo \(p^h\) is
\[
          C_j(t)=\!\!\prod_{\substack{1\le d\le p^j\\p\nmid A_j+d}}
                         (p^j(t-1)+A_j+d).
\]
This expression remains correct when a window does not contain the highest free digits, since their omitted contributions multiplied by \(p^j\) vanish modulo \(p^h\). Each \(C_j\) is a unit, constant modulo \(p\), and satisfies \(C_j(t+v p^i)\equiv C_j(t)\bmod p^{i+1}\) for \(i\ge1\). Hence \(t\mapsto t\prod_{j>0}C_j(t)\) permutes the units modulo \(p^h\): it permutes them modulo \(p\), and its \(p\) lifts above each unit class map bijectively onto the \(p\) lifts above its image, since the coefficient multiplying \(v p^i\) is a unit. This extends the zero-boundary ratio calculation of their Lemma 2.2 to arbitrary boundaries. The ratio \(z_t/z_{t-1}\) is a constant phase times \(\chi\) of this permutation. Consequently
\[
             \sum_{p\nmid t}|z_t-z_{t-1}|^2=2\varphi(p^h).
\]
If \(\overline z\) is the block mean, the left side is at most \(4\sum_t|z_t-\overline z|^2=4p^h(1-|\overline z|^2)\). Thus every choice of boundary digits contracts by a uniform absolute factor less than one; there is no probability cost for zero boundary digits. Separate free blocks by \(h-1\) fixed digits and fix the bottom \(h-1\) digits. No window touches two free blocks, so their averages factor. With \(B\) free low digits (fixed high prefix) this gives \(\ll\exp(-c B/(h+1))\) for every linear twist, with absolute constants. Fixing the high prefix also leaves this argument unchanged.

For \(\chi=1\), a consecutive pair of digits gives the mean \(D_p(\theta+\lambda)D_p(\theta+p\lambda)\), where \(D_p(x)=p^{-1}\sum_{d=0}^{p-1}e(dx)\). One has \(1-|D_p(x)|^2\gg \min(p^2\|x\|^2,1)\): for \(\|x\|<1/p\) expand the square and retain differences up to \(p/2\), and for \(\|x\|\ge1/p\) use the geometric sum. The difference of the second argument and \(p\) times the first is \((1-p)\theta=u/M\), so at least one of the pair contracts by \(\gg \|u/M\|^2\). With \(B\) digits the bound is \(\ll\exp(-c B\|u/M\|^2)\); it uses no buffers or unit depth. In particular, for arbitrary nontrivial pairs we can use the exponent
\[
       \eta_p\gg\frac{1}{\max(M^2,h+1)\log p}
\]
in a Fourier estimate of the form \(\ll L^{-\eta_p}\) on a complete period \(L=p^B\). If some chosen pair has a nontrivial unit character it instead gives the stronger \(\eta_p\gg1/((h+1)\log p)\), regardless of its valuation character.

Here are the quantitative choices in combining different primes. For \(s_0\) primes set \(H=\lfloor X^{1/(8s_0)}\rfloor\), take \(L_p\) the least power of \(p\) at least \(H^{1+\eta}\), and choose \(\eta\) below the exponent available at at least one nontrivial component, with \(0<\eta\le1/4\). The product \(\prod L_p\le H^{s_0(1+\eta)}\prod p\). When \(p^{h_p-1} H<L_p\), the usual carry replacement changes the \(j\)-shift correlation by \(O(\sum_p p^{h_p-1}j/L_p+s_0j/X)\) for \(j\le H\): discard the \(j\) positions preceding each boundary of size \(L_p/p^{h_p-1}\), and all higher windows cancel from the difference. The remaining truncated correlation averages over pairwise-coprime periods; the Chinese remainder theorem factors it, with an interval averaging error \(O(\prod L_p/X)\). For the nontrivial component, Parseval and Cauchy–Schwarz bound the average of the absolute truncated correlations over \(j\le H\) by \(O(\sqrt{L_p/H}\,L_p^{-\eta})\), which is \(O(\sqrt p\,H^{-\eta/2})\). Van der Corput now bounds the squared normalized Fourier mean by the sum of these errors, including \(O(1/H)\). These are the same carry/CRT steps as in the cited argument, but with the displayed quantitative local constants. A fixed linear twist in \(n\) has no effect on the absolute correlation bounds.

## Using the estimates in the two ranges

For the growing roughness assertion take all odd primes \(p\le Y=\kappa_R\sqrt{\log X}\) not dividing \(R\), with \(M=R\), \(h=1\). Then \(s_0\ll Y/\log Y\) and the log of the joint group order is \(O_R(Y)\). The bound above gives normalized Fourier error \(\exp(-c_R\log X/Y)\) uniformly at every nontrivial character, after adjusting constants; factors polynomial in \(Y\) are absorbed. Fourier inversion therefore gives total variation \(o(1)\) for \(\kappa_R\) sufficiently small. Dividing \(n!\) by fixed \(|c|\) only translates each state.

For the tested primes \(p\), \(p^R\mid N\) uniformly for large \(X\), as \(p\ll_R\sqrt{\log X}\) and \(R\) is fixed. If \(p\mid w\) in any of the pure or Wang-shaped residuals, then \(p^R\mid r\) for every odd \(p\mid w\) in the tested set. The two-sided local identity requires \(v_p(N)\equiv0\bmod R\) and \(U_p(N)\in s((\mathbb Z/p)^\times)^R\). These are necessary by the [basic ray congruences](factorial-multiprime-digital-cofactor-screens.md#joint-finite-prime-screening). Call \(p\) forbidden if its state fails the test. Under the uniform joint law, allowed probabilities are exactly \(1/[R\gcd(R,p-1)]\), independently. The expected forbidden harmonic mass up to a cutoff \(Z\le Y\) is \(\beta_R\log\log Z+O_R(1)\) by Mertens in fixed progressions. The centered variables are independent with total variance at most \(\sum_p p^{-2}\); Kolmogorov's maximal inequality controls all prefixes with probability \(1-O(T^{-2})\) at deviation \(T\). Let \(T\to\infty\) sufficiently slowly relative to \(\log\log \min(Y,W_{\min}^{1/32})\). With probability \(1-o(1)\) (and therefore on all but \(o(X)\) actual rows) the forbidden harmonic mass is at least \((\beta_R-o(1))\log\log Z\) simultaneously for all \(Z\) between \(\min(Y,W_{\min}^{1/32})\) and \(Y\).

For a given \(W\), sieve only its forbidden primes at most \(Z=\min(Y,W^{1/32})\). Here is a direct upper bound so that no complete-period assumption on \(W\) is needed. Set \(z=W^{1/8}\) and let \(D\) consist of squarefree integers \(d\le z\) supported on the forbidden primes at most \(Z\). With \(G=\sum_{d\in D}1/\varphi(d)\), the elementary square-weight sieve gives at most \(W/G+O(z^4)\) integers avoiding those primes. In detail take weights \(\lambda_1=1\) with \(\lambda_d/d=\sum_{r\in D,\ d\mid r}\mu(r/d)y_r\), where \(y_r=\mu(r)/(G\varphi(r))\); each avoiding integer has weight one in \((\sum_{d\mid w,d\in D}\lambda_d)^2\). The main quadratic form is \(\sum_{r\in D}\varphi(r)y_r^2=1/G\), by expanding the gcd in \(1/[d,e]\). The floor error is \(O((\sum|\lambda_d|)^2)=O(z^4)\), since \(|\lambda_d|\le d/\varphi(d)\le z\). Also
\[
          G=\prod_{p\ {\rm forbidden},\,p\le Z}(1-1/p)^{-1}
                   \Pr[D_*\le z],
\]
where \(D_*\) is the product of independent prime choices with inclusion probabilities \(1/p\). Since \(\mathbb E\log D_*\le\sum_{p\le Z}(\log p)/p\le\log Z+O(1)\), Markov's inequality gives \(\Pr[D_*\le z]\gg1\). Thus the number of allowed parameters is \(O(W(\log Z)^{-\beta_R+o(1)}+\sqrt W)\), giving the claimed simultaneous estimate.

For high precision at the fixed prime set, consider mixed characters with at least one nontrivial unit character. Use \(\eta\gg1/(\kappa\sqrt{\log X})\). The carry loss \(p^{h_p-1}\) is at most \(\exp(\kappa\sqrt{\log X})\), outweighed by \(H^\eta\) for small enough \(\kappa\). The above Fourier error becomes \(\exp(-C_{\mathcal P}\sqrt{\log X}/\kappa)\). At any specified valuation-and-unit tuple, Fourier inversion therefore gives its probability as
\[
 \frac{\Pr[\text{specified valuation tuple}]}
                         {\prod_{p\in\mathcal P}\varphi(p^{h_p})}
                     + O\bigl(\exp(-C_{\mathcal P}\sqrt{\log X}/\kappa)\bigr).
                   \tag{3}
\]
The main term here is exactly the contribution of the characters with all unit components trivial; full valuation equidistribution is not claimed at these large moduli. To bound that main term, now use the same carry/CRT argument just on pure valuation characters. Their functions use no windows, so the carry loss has no growing \(p^{h_p-1}\) factor. At any nonzero frequency vector take \(\eta=c_{\mathcal P}\max_p\|u_p/M_p\|^2\), using the Gaussian two-digit estimate at the maximizing base. Even for tiny \(\eta\) the bound is uniform (then its right-hand side is just \(O(1)\)). It gives the normalized Fourier bound
\[
                    O_{\mathcal P}\left(
             \exp\left(-c'_{\mathcal P}\log X\,\sum_p\|u_p/M_p\|^2\right)\right),
\]
since the maximum dominates the average and the extra CRT and end errors decay by a fixed power of \(X\). Summing the Gaussian in each coordinate and dividing by \(\prod M_p\) bounds any valuation tuple by
\[
          O_{\mathcal P}\!\left(\prod_p\bigl(M_p^{-1}+(\log X)^{-1/2}\bigr)\right)
                       =O_{\mathcal P}((\log X)^{-|\mathcal P|/2}).
\]
Therefore a bounded number of joint atoms has probability
\(O_{\mathcal P}((\log X)^{-|\mathcal P|/2}/\prod M_p)\), with the mixed-character error negligible for small \(\kappa\).

For the divisibility conditions in (1), at each prime the local equations force \(v_p(a)=0\) and \(U_p(N)\in s((\mathbb Z/p^{h_p})^\times)^{M_p}\), by the two-sided argument: for the reverse direction \(p^R\mid r_b\) prevents \(p\mid k\) by \(R\)-freeness. This gives \(v_p(N)\equiv0\bmod M_p\) and a unit coset with \(p-1\) elements. Therefore only a bounded number of the atoms in (3) can occur, no matter which multiple \(R\) was used.

For (2), write \(H_p=((\mathbb Z/p^{h_p})^\times)^{M_p}\), the subgroup of order \(p-1\), and \(e_p=v_p(a)\). The value \(D/s\) is in \(H_p\) because \(N+s\equiv s\bmod p^{h_p}\) and every unit \(R\)-th power lies in \(H_p\). In a forward ray, \(D/s-q_p\equiv (a/s)k^R\). For each candidate \(d\in H_p\), \(w_p=v_p(d-q_p)\) is at most \(v_p(q_p^{p-1}-1)\), a fixed finite bound; this valuation is well-defined below \(h_p\) for large \(X\). Hence \(k\) is a unit (otherwise \(p^R\) divides the right side), \(e_p=w_p\), and \(U_p(N)/s\) lies in the one prescribed \(H_p\)-coset at precision \(h_p-w_p\). Its lift to precision \(h_p\) has at most \(p^{w_p}(p-1)\) elements. In a reverse ray with unit \(k\), use \(a/s=q_p+d\bmod p^{h_p}\) for some \(d\in H_p\); the identical control holds since \((-q_p)^{p-1}=q_p^{p-1}\). With nonunit \(k\) in the reverse ray one just has \(a/s\equiv q_p\bmod p^{h_p}\), giving \(e_p=0\) and at most \(p-1\) units. In all cases \(v_p(N)\equiv e_p\bmod M_p\) and the number of joint atoms is bounded in terms of \(\mathcal P\) and \(q_p\) alone, uniformly in all multiples \(R\). Equation (3) proves (1) for these classes too.

## A single roughness screen for all growing depths

One can make the pure-parameter count simultaneous over **unbounded** depths. Let \(R_{\min}(X)\to\infty\) and \(W_{\min}(X)\to\infty\) be arbitrary. On all but \(o(X)\) rows, simultaneously for every \(R\ge R_{\min}(X)\) and every \(W\ge W_{\min}(X)\), the number of allowable pure or Wang parameters in \(1\le w\le W\) is
\[
                        \ll_c W
                      \bigl(\log\min(\log X,W)\bigr)^{-1+o(1)}.   \tag{4}
\]
In fact, with \(Y=(\log X)^{1/100}\), for all \(R\ge(\log X)^{2/5}\) at most three primes \(p\le Y\) are allowed to divide any such parameter on these rows. This gives the exponent \(-1\) with no \(o(1)\) loss in that range. At \(R>C_c Y\log X\) there is at most one such prime. In particular a \(Y\)-smooth parameter has at most three distinct prime factors in the first range, and at most one in the second. For \(w\le W\) this gives at most \(O((1+\log W)^3)\) or \(O(1+\log W)\) allowable \(Y\)-smooth parameters, respectively. No assertion is made that an allowable parameter produces an actual residual.

For the proof, a prime \(p\le Y\) dividing \(w\) necessarily satisfies \(R\mid V_p=v_p(N)\). Indeed \(p^R\) divides the pure or Wang offset; the forward equation forces \(a,k\) units, and in the reverse direction a nonunit \(k\) would imply \(p^R\mid a\), impossible. We first use just this valuation condition for large \(R\).

For distinct tested primes \(p_0,p_1,p_2,p_3\), if they all are allowed, then
\[
    R\mid D_i=(p_i-1)V_{p_i}-(p_0-1)V_{p_0}\quad(1\le i\le3).
\]
By Legendre's digit-sum formula, these are differences of the adjusted digit sums \(s_p(n)+(p-1)v_p(|c|)\), so \(|D_i|\le C_cY\log X\). For a modulus \(M\ge(\log X)^{2/5}\), expand the three congruences \(D_i\equiv0\bmod M\) by Fourier. The pure valuation estimate and the preceding CRT correlation proof give, at free frequencies \(u_1,u_2,u_3\), the uniform bound
\[
 O\!\left(\exp\left[-c\,\frac{\log X}{\log Y}
            \sum_{i=1}^3\|(p_i-1)u_i/M\|^2\right]\right)
\]
for the normalized Fourier mean. For clarity, at the active base take its period to be the greatest power of \(p_*\) at most \(X^{1/32}\), and choose \(H\) as the integer part of the \(1/(1+\eta)\) power of that period; use the least adequate powers at the other bases. This removes the rounding factor at the active base in the correlation bound, while the other rounding factors are harmless in the CRT product. The active exponent can be chosen proportional to the largest squared phase distance divided by \(\log Y\); this dominates the displayed sum up to a fixed factor. A zero active phase uses the bound one. The same proof applies to any two distinct test primes and one free frequency. Constants here are absolute for the fixed two or four bases, uniformly in the primes up to \(Y\).

Summing in each free frequency, since \((p_i-1)u_i/M\) covers a grid of denominator \(M/\gcd(p_i-1,M)\) with equal multiplicities, gives probability
\[
       O\!\left(\prod_{i=1}^3
          \left[\frac{\gcd(p_i-1,M)}{M}
                 +\sqrt{\frac{\log Y}{\log X}}\right]\right)
                   =O((\log X)^{-117/100})
\]
for the three congruences. The fixed adjustments from \(|c|\) give only phases of absolute value one. Union over the at most \(Y^4\) prime choices and \(O_c(Y\log X)\) moduli between \((\log X)^{2/5}\) and \(C_cY\log X\) still gives \(o(1)\), since \(117/100>105/100\). For \(R>C_cY\log X\), any pair forces \(D_1=0\). Use the one-congruence estimate at one test modulus \(M=\lceil(\log X)^{2/5}\rceil\) and union over \(Y^2\) pairs; this again gives \(o(1)\), with no union over the unbounded \(R\). This proves the asserted limits of three and one allowed primes. Sieve away all the other primes up to \(\min(Y,W^{1/32})\) as previously; omitting at most three prime factors changes the Mertens product by a bounded factor.

For the remaining range \(R_{\min}(X)\le R<(\log X)^{2/5}\), use the full valuation–and–unit tuples at all \(p\le Y\), with \(M_p=R\), \(h_p=1\). The quantitative digit bound gives TV error \(\exp(-(\log X)^{c_0})\) for some absolute \(c_0>0\), uniformly in these \(R\): the Fourier saving has exponent \(\gg\log X/(R^2Y)\ge(\log X)^{19/100}\), while the log of the group size is \(O(Y\log\log X)\). Thus the union of these errors is still \(o(1)\). Under the product law each allowed-prime indicator \(I_{p,R}\) has probability at most \(1/R\). At any cutoff \(Z\le Y\),
\[
 \log\mathbb E\exp\!\left((\log R)\sum_{p\le Z} I_{p,R}/p\right)
       \le R^{-1/2}\log R\,(\log\log Z+O(1)),
\]
by \(R^{1/p}-1\le R^{1/2}(\log R)/p\). Take a tolerance \(\varepsilon_X\to0\) with \(\varepsilon_X\ge R_{\min}^{-1/4}\) and \(\varepsilon_X\log\log\min(Y,W_{\min}^{1/32})\to\infty\). The allowed harmonic mass exceeds \(\varepsilon_X j\) at a cutoff \(Z=\min(Y,\exp(\exp j))\) with probability at most \(R^{-\varepsilon_X j/2}\) for integers \(j\) starting at the logarithmic-logarithmic scale of \(\min(Y,W_{\min}^{1/32})\), up to rounding. Summing this geometric tail over those \(j\) and over \(R\ge R_{\min}\) is \(o(1)\); the starting exponent \(\varepsilon_X j/2\) tends to infinity and \(1/\varepsilon_X\le R_{\min}^{1/4}\). Intermediate cutoffs follow by monotonicity. Consequently the forbidden harmonic mass is \((1-o(1))\log\log Z\) at all sieve cutoffs \(Z=\min(Y,W^{1/32})\) in the required range, simultaneously in all these \(R\). This establishes (4) by the same square-weight sieve.

All screens still concern the specified shapes or divisibilities of the residual. They impose no assertion on a generic isolated square owner.
