# Growing cubic towers: simultaneous typical parity-kernel bounds

*AI-assisted proof note. These are bounds on the largest square-divisor roots, not an exclusion of arbitrary intermediate square factors or a proof of squarefree infinitude.*

Write \(G(M)=\operatorname{sf}(M)/4^{\omega(\operatorname{sf}(M))}\), where \(\operatorname{sf}\) is the positive squarefree parity kernel. Fix \(C>0\). For a relative-density-one set of primes \(r\in[X,2X]\), simultaneously for every \(0\le J\le C\log X\), put \(n=3^Jr\). Then
\[
 \log G(2^n+1)\ \ge\
 \frac{2}{\log3}\bigl((\log n)^2-(\log r)^2\bigr)
       +2\log r-O_C\bigl(1+(J+1)\log\log\log X\bigr).
 \tag{1}
\]
In particular \(J=\lfloor C\log X\rfloor\) gives a lower leading coefficient
\[
  \frac{2}{\log3}\left(1-\frac{1}{(1+C\log3)^2}\right)
\]
in front of \((\log n)^2\). There is also a pointwise version for large odd prime \(r\) and unrestricted \(J\), using error \(O(1+(J+1)\log\log(3n))\). Thus the pointwise result already gives this leading coefficient; the analytic argument sharpens the summed logarithmic loss and makes the cutoff simultaneous on typical prime ranks.

## Factorization and local independence of the limbs

For \(t_j=3^j r\), let \(Q_j=\Phi_6(2^{t_j})=(2^{t_j})^2-2^{t_j}+1\). Then
\[
 2^{3^J r}+1=(2^r+1)\prod_{0\le j<J}Q_j.
\]
Each new limb has gcd at most 3 with the full prior product, by evaluating \(X^2-X+1\) at \(X=-1\). All the displayed factors have exact valuation one at 3 for \(r>3\), since \(v_3(2^r+1)=1\) by LTE and every \(t_j\) is odd. Thus the parity kernels away from 3 are pairwise coprime, and deleting the even number of excess factors 3 increases \(G\) (since \(G(3)=3/4\)). In particular \(G(2^{3^Jr}+1)\) is at least the product of the \(G\)-values of the displayed factors.

The [eventual exact cubic class order](cubic-ramified-exact-ideal-orders.md), regulator and genus identities give, for \(D_j=\operatorname{sf}(Q_j)\),
\[
 t_j^2\,2^{\omega(D_j)} \ll \sqrt{D_j}\,L(1,\chi_{D_j}).
 \tag{2}
\]
In particular \(G(Q_j)\gg t_j^4/(\log(3t_j))^2\) pointwise. To see the latter with the genus factor retained, if \(G(Q_j)>t_j^4\) there is nothing to prove; otherwise \(4^{\omega(D_j)}\ll\sqrt{D_j}\) implies polynomial size of \(D_j\) in \(t_j\), and the elementary \(L(1)\ll\log(2D_j)\) suffices. The [odd plus regulator bound](dyadic-correlated-euler-kernels.md) gives \(G(2^r+1)\gg r^2/(\log(3r))^2\), and the typical counterpart at quadratic scale. Summing the pointwise logarithms gives the stated pointwise version.

## Uniform tails despite the growing base

Set \(A_j=2^{3^j}\). At an auxiliary odd prime \(\ell\ne3\), use the Legendre proxy of \((A_j^r)^2-A_j^r+1\) and the indicator of its vanishing. The difference from the actual symbol \(\chi_{D_j}(\ell)\) is at most the indicator: at nonhits, removing a square leaves the Legendre symbol unchanged. The proxy and indicator only depend on \(r\) modulo \(u_{\ell,j}=\operatorname{ord}_\ell(A_j)\). Uniformly in \(j\),
\[
  u_{\ell,j}\ \ge\
    \frac{\operatorname{ord}_\ell(2)}{3^{v_3(\ell-1)}}.
\]
The primes where \(\operatorname{ord}_\ell(2)\le\sqrt\ell\,\exp(2\sqrt{\log\ell})\) have convergent reciprocal sum. This is the same elementary product and [Ford shifted-prime divisor estimate](https://annals.math.princeton.edu/wp-content/uploads/annals-v168-n2-p01.pdf) argument as in [Pineda Montoya, Lemma 10.3](https://hexagonmath.org/pdf/2612.01618v1): on \([Y,2Y]\), bound the primes of order at most \(\sqrt Y\exp(-2\sqrt{\log Y})\) using the product of \(2^a-1\) up to that threshold. For the remaining primes the order divides \(\ell-1\) in a band with endpoints \(\sqrt Y\exp(-2\sqrt{\log Y})\) and \(2\sqrt Y\exp(3\sqrt{\log Y})\), whose Ford log-ratio parameter is \(O((\log Y)^{-1/2})\). The resulting prime count is \(O(Y/(\log Y)^{1+\delta})\) for some \(\delta>0\).

The primes where \(3^{v_3(\ell-1)}>\exp(\tfrac12\sqrt{\log\ell})\) are also reciprocal-summable: on the same dyadic interval they are \(1\bmod q\) for a power \(q\) of 3 at least \(\exp(\tfrac12\sqrt{\log Y})\) and at most three times that number, and the weighted count of all integers of this class is \(O(1/q)\). Remove also the common reciprocal-summable exceptional set \(\tau(\ell-1)>(\log\ell)^4\), which controls \(2^{\omega(u_{\ell,j})}\). Thus the retained primes satisfy the order and divisor bounds of the [correlated Euler moment argument](dyadic-correlated-euler-kernels.md) uniformly in \(j\), with a fixed positive exponential-in-\(\sqrt{\log\ell}\) saving margin.

The coset sum for the proxy is \(O(\sqrt\ell)\) after completion: the degree-two polynomial has two simple nonzero roots for \(\ell\ne2,3\), so its quadratic character remains nontrivial after twisting by the characters used in the multiplicative coset indicator. The hit indicator has at most two congruence classes modulo \(u_{\ell,j}\), and its conditioned mean is at most \(2\varphi(g)/\varphi(u_{\ell,j})\) when the shared divisor is \(g\). The high-moment tuple argument of the cited note therefore gives \(m\)-norm \(O(\log(m+2))\) uniformly in \(j\) and in the cutoff, for the absolute signed proxy sum and the hit sum weighted by \(1/\ell\). The omitted prime reciprocal mass is bounded by one constant for every \(j\). This gives a uniform double-exponential tail in the logarithmic threshold.

To transfer to actual primes, shorten the product to \(z=(\log X)^{1/3}\); all the relevant local orders divide \(\operatorname{lcm}(1,\dots,\lfloor z\rfloor)\), whose logarithm is \(O(z)\), independently of \(j\). Brun–Titchmarsh dominates the prime expectation of any nonnegative residue function by a constant times its Haar-unit expectation. Then enlarge the product to any fixed polylogarithmic cutoff: the possible added logarithmic mass is uniformly bounded by Mertens.

For \(Z_j=t_j^4/G(Q_j)>1\) the conductor \(D_j\) is bounded by \(O(t_j^8)\), and for \(j\le C\log X\) one common polynomial conductor cap \(X^{B_C}\) works for every pair \((r,j)\). [Granville–Soundararajan, Proposition 2.2](https://arxiv.org/pdf/math/0206031) approximates \(L(1,\chi_{D_j})\) by its product through a fixed polylogarithmic cutoff outside \(O_C(X^{1/2})\) exceptional conductors, on choosing its fixed parameter large enough. The total number of exceptional pairs is also \(O_C(X^{1/2})\): \(t_j=3^j r\) uniquely specifies \((r,j)\) for prime \(r>3\), and each \(D_j\) determines \(t_j\) by the exact fundamental-unit formula and strict growth of that unit with \(t_j\). The exceptional count is not separately paid for each \(j\).

By (2), \(Z_j\ll L(1,\chi_{D_j})^2\). The uniform short-product tail therefore bounds the proportion of remaining \(r\) with \(Z_j>u\) by \(O_C(\exp(-c u^\delta))\), for some fixed \(c,\delta>0\), uniformly in \(j\le C\log X\). Choose \(u=(\log\log X)^K\) with \(K\delta>1\), apply the union bound to \(O_C(\log X)\) limbs, and also impose the quadratic-scale estimate for \(2^r+1\) at threshold \(u\). The excluded relative prime count tends to zero. On every remaining rank,
\[
 \begin{aligned}
 \log G(2^{3^Jr}+1)
 &\ge 2\log r+4\sum_{j=0}^{J-1}(\log r+j\log3)-(J+1)\log u \\
 &= \frac{2}{\log3}\bigl((\log n)^2-(\log r)^2\bigr)
       +2\log r-2J\log3-(J+1)\log u ,
 \end{aligned}
\]
up to a harmless fixed constant. This proves (1).


For the even minus branch fix \(s\ge1\), replace \(r\) in the tower nodes by \(2^s r\), and use \(\Phi_3\) limbs and the factorization of \(x^3-1\). The initial scale has exponent \(4s\) in \(r\), by the correlated dyadic Euler bounds, and every limb is again quartic at its own scale. The local orders now remove a factor at most \(2^s3^{v_3(\ell-1)}\), harmless for fixed \(s\). Every factor still has valuation one at \(3\) for \(r>3\); the gcd comparison with prior factors is again supported at \(3\). Thus the analogous simultaneous inequality has leading difference of log squares based on \(t_0=2^s r\), initial contribution \(4s\log r\), and the same size of error (with constants also depending on \(s\)).
