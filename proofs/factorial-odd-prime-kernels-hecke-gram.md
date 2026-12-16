# Hecke character bounds for odd-prime kernels of shifted factorials

*AI-assisted proof note. The argument uses established character-sum and subconvexity theorems, without invoking the recently checked abc result. It controls small higher-power kernels, not isolated intermediate square factors.*

Let \(\ell\) be a fixed odd prime, \(d=\ell-1\), \(\beta=103/512\), and use \(L=\log N,\ \mathcal L=\log\log N\). There is \(\eta_\ell>0\) such that the following holds uniformly over a prescribed rational \(\ell\)-power class, which may depend on \(N\). For \(k<128/(103d)=1/(4d\beta)\), the number of triples
\[
 N\le n\le2N,\qquad 0<|A|\le e^{\eta_\ell N},\qquad
 A\text{ in the prescribed class},\qquad
 n!+A=D y^\ell,\quad
 0<D\le\exp(kL^2/\mathcal L)
\]
with \(D\) free of \(\ell\)-th prime powers is at most \(N^{4d\beta k+o(1)}\). For a fixed nonzero shift the same bound applies when the \(h\)-free kernel is in that range for any fixed \(h\) divisible by \(\ell\), since the \(\ell\)-free kernel divides the \(h\)-free kernel.

## Shared Kummer data and the arithmetic bound

Work over \(K=\mathbb Q(\zeta_\ell)\). Write \(A=A_0 s^\ell\), with \(A_0>0\) the \(\ell\)-free integer representing the common class and \(s\) a signed nonzero integer. Let \(\chi_D\) be the order-dividing-\(\ell\) Kummer Hecke character of \(D\), with value zero at its conductor primes; use the same identification of \(\ell\)-th roots of unity in all characters. Distinct \(D\)'s give distinct characters: if \(D_1/D_2\) is an \(\ell\)-th power in \(K\), the field norm and \(\gcd(d,\ell)=1\) make it an \(\ell\)-th power in \(\mathbb Q\), so the two \(\ell\)-free kernels must coincide.

For a given actual triple, call \(p\le N\) bad if \(v_p(n!)\le v_p(A)\). Then
\[
 \sum_{p\ {\rm bad}}\frac{\log p}{p}\le 2\eta_\ell .
 \tag{1}
\]
For any good \(p\ne\ell\), \(A/D=y^\ell/(1+n!/A)\) is an \(\ell\)-th power in \(\mathbb Q_p\) by Hensel on the principal units. Thus at all prime ideals above \(p\) the local Kummer data for \(D\) equal those for \(A_0\). This includes equality of zero values when the character is ramified. The bounded set of primes over \(\ell\) will not be used in the test vector.

For fixed \(D\), there are \(O_\ell(1)\) triples in the dyadic block. To see this, use short windows \([M_0,(1+\epsilon_\ell)M_0]\) for fixed sufficiently small \(\epsilon_\ell>0\). Write \(z_i=y_i/s_i\) for each solution, so \(D z_i^\ell=A_0+i!/s_i^\ell\). For primes \(p\le M_0\), \(p\ne\ell\), \(p\not\equiv1\bmod\ell\), retain the positive exponents
\[
 E_p=\big[v_p(M_0!)-v_p(A_0)
                -\ell\max(v_p(s_i),v_p(s_j))\big]_+ .
\]
Where \(E_p>0\), \(D z_i^\ell\) and \(D z_j^\ell\) have valuation \(v_p(A_0)\). Since \(A_0,D\) are \(\ell\)-free, \(z_i,z_j\) are units and division shows \((z_i/z_j)^\ell\equiv1\bmod p^{E_p}\). The power map is bijective on units at these primes, so \(z_i-z_j\equiv0\bmod p^{E_p}\). The log product of the retained moduli is \(((\ell-2)/(\ell-1)+o(1))M_0\log M_0\), by the prime number theorem in progressions and Legendre's factorial formula; the discarded valuation costs only \(O(\eta_\ell N)\). But the numerator \(y_i s_j-y_j s_i\) has log magnitude at most \(((1+\epsilon_\ell)/\ell+o(1))M_0\log M_0\), strictly smaller. Thus all labels \(i!/A_i\) in the window for this \(D\) agree. A label can occur at at most two indices: equality at \(i<j\) makes \(j!/i!\) an integer \(\ell\)-th power, and [Erdős–Selfridge](https://doi.org/10.1215/ijm/1256050816) gives \(j-i\le1\). At a fixed index the label fixes \(A\). This proves the bound.

## A smooth ideal test and the Hecke Gram comparison

Set \(Q=\exp(kL^2/\mathcal L)\). Fix \(B\) with \(4d\beta k<B<1\), put \(H=\exp(BL^2/\mathcal L)\), and \(t=L^3\). Use the \(N\)-smooth integral ideals of norm at most \(H\) that have no prime ideal divisor of norm at most \(t\). Their number \(V_t\) satisfies \(V_t/H=N^{-B+o(1)}\). Moreover, the proportion divisible by a specified prime ideal of norm \(t<q\le N\) is \((1+o(1))q^{-\alpha}\), uniformly, where \(\alpha=1-\xi(\log H/L)/L\) is the Dickman saddle parameter. These facts follow by the [Scourfield smooth-ideal estimate](https://doi.org/10.5802/jtnb.468), the bounded-shift Dickman ratio, and Bonferroni to order \(\lceil\mathcal L^2\rceil\) on the primes of norm \(\le t\). In detail the Bonferroni ideals have log norm \(O(\mathcal L^3)\); in the smooth-count ratios the error \(O(\mathcal L/L)\) is multiplied at worst by \(O((\log t)^2)\) relative to the avoidance product. The elementary symmetric tail is negligible because the sum of the inverse saddle-point weights is \(O(\log\log t)\). This is the prime-ideal version of the [short smooth sieve](factorial-squareclass-exponential-shift-menus.md#retaining-the-smooth-mass-after-sieving).

Choose one candidate \(D_0\), use its character on this support, and use zero outside it. Weight ideal coordinates by \(w(\mathfrak a)=\exp(-N\mathfrak a/H)\). The test has squared norm at most \(V_t\). Zeros of \(\chi_{D_0}\) remove only \(o(V_t)\): the log of its conductor is \(O_\ell(\log Q)\), so the sum of \(q^{-\alpha}\) over conductor primes above the cutoff \(t\) is \(o(1)\). For any other candidate, local character values agree off the bad sets from the two actual triples. Each bad rational prime contributes at most \(d\) prime ideals with individual probability at most \(O(p^{-\alpha})\), and
\[
 \max_{2\le p\le N} p^{1-\alpha}/\log p=O(1).
\]
The maximum is bounded at the endpoints by the defining equation for \(\xi\). Thus (1) costs only \(O_\ell(\eta_\ell)V_t\) on the test support. The real part of its inner product with every weighted character vector is \(\gg_\ell V_t\) for sufficiently small \(\eta_\ell\), as \(w\ge e^{-1}\) on the support.

For two distinct candidates, the primitive part of \(\chi_{D_i}\overline{\chi_{D_j}}\) has conductor norm \(q\ll_\ell Q^{2d}\). At primes outside \(\ell D_iD_j\) the Kummer extension is unramified; at tame primes the conductor exponent is at most one, and at primes over \(\ell\) the finite local \(\ell\)-power quotient bounds it uniformly. The product may omit extra Euler factors at primes in the two individual conductors. On \(\Re s=1/2\) these cost \(Q^{o(1)}\), by the bound on the number of distinct prime-ideal divisors of an ideal of norm \(O(Q^{2d})\). The primitive character is nonprincipal, so exponential smoothing and a Mellin shift to \(\Re s=1/2\) give
\[
 \left|\sum_{\mathfrak a} e^{-N\mathfrak a/H}
                 \chi_{D_i}(\mathfrak a)\overline{\chi_{D_j}(\mathfrak a)}\right|
 \ll_{\ell,\epsilon} H^{1/2} q^{\beta+\epsilon}Q^{o(1)}.
\]
Here use [Han Wu, Theorem 1.1](https://arxiv.org/abs/1604.08551) for the hybrid Hecke central-value bound and [Blomer–Brumley](https://annals.math.princeton.edu/2011/174-1/p18) for \(\theta=7/64\); Wu's exponent is \(1/4-(1-2\theta)/16=103/512\). The norm twist in the Mellin integral contributes only polynomial growth in the imaginary parameter, absorbed by the gamma factor.

The diagonal is \(O_K(H)\) by ordinary ideal counting. Since the off-diagonal bound is \(o(V_t)\), Cauchy–Schwarz applied to the sum of the character vectors against the test gives \(O(H/V_t)=N^{B+o(1)}\) possible \(D\)'s. Let \(B\downarrow4d\beta k\) and use the uniform arithmetic count per \(D\). This proves the stated result.

## A pointwise polynomial lower bound for one fixed shift

For a fixed \(A\ne0\), every sufficiently large \(n\) has \(\ell\)-free kernel
\[
 D>n^\kappa \qquad
 \left(\kappa<\frac{\exp(1/(1+\cos(\pi/\ell)))}{2d\beta}\right).
\]
In particular at \(\ell=3\) any fixed \(\kappa<2.42049\ldots\) works. For large \(n\), \(A/D=y^\ell/(1+n!/A)\) is an \(\ell\)-th power in every \(\mathbb Q_p\) for \(p\le n\), including \(p\mid\ell A\) by the available valuation margin. Thus its Kummer character is 1 on every \(n\)-smooth ideal. If it is nonprincipal and \(D\le n^\kappa\), take \(H=n^u\) with \(2d\beta\kappa<u<\exp(1/(1+\cos(\pi/\ell)))<2\), also taking \(u>1\). By the smooth-ideal asymptotic and partial summation, the \(n\)-smooth ideals carry proportion \(\rho(u)=1-\log u\) of the exponential ideal weight. At all other ideals the real character value is at least \(-\cos(\pi/\ell)\), so the real weighted sum is \(\gg H\) by the choice of \(u\). The same Wu–Mellin estimate for this single conductor \(q\ll_{\ell,A} D^d\) gives \(o(H)\), a contradiction. If the character is principal, \(A/D=y_0^\ell\) for a fixed integer \(y_0\). The same CRT over \(p\not\equiv1\bmod\ell\) compares the actual \(y\) to \(y_0\) and forces equality for large \(n\), impossible. This proves the pointwise claim without an abc input.

## Averaging the nontrivial powers

The pointwise exponent can be increased to any \(\kappa<U_\ell/(2d\beta)\), where \(\rho(U_\ell)=1/\ell\). For \(\ell=3\), \(U_3=e^{2/3}\) and this is the same constant as above. Instead of using only the real part of one character, average all \(\ell-1\) nontrivial powers before taking the smoothed ideal sum. The average value is \(1\) on split ideals, \(-1/(\ell-1)\) on nonzero nonsplit values, and \(0\) at zeros. The smoothed main lower bound now needs only \(\rho(u)>1/\ell\). Each power remains nonprincipal and has the same conductor because \(\ell\) is prime, so each has the same \(o(H)\) upper bound. The fixed-shift principal case is unchanged.

There is also a pointwise-scale result for the moving class: for any \(\kappa<U_\ell/(4d\beta)\), there are at most \(O_\ell(1)\) triples in the stated moving class with \(D\le N^\kappa\), if \(\eta_\ell\) is small enough depending on the slack. Indeed compare distinct candidates using their quotient character and its nontrivial powers. Take \(H=N^u\) with \(4d\beta\kappa<u<U_\ell\). In both the smooth and unsmoothed counts omit prime ideals of norm at most \(t=\log N\). Bonferroni and partial summation give the same asymptotic smooth proportion \(\rho(u)\) for the exponentially weighted ideal count after this deletion. For the unsmoothed smoothness restriction dropped, use the ordinary ideal-count asymptotic on each Bonferroni term; for the smooth count use (2)'s fixed-\(u\) counterpart, where the Dickman function is continuous and locally Lipschitz. All truncation errors are negligible because the log norms of the Bonferroni products are \(O((\log\log N)^3)\). On the remaining smooth ideals, the error from primes bad for either row is \(O_\ell(\eta_\ell)\) in relative mass, using (1) as above, and the loss from zeros at primes of norm \(>t\) dividing either conductor is \(o(1)\), since the log conductor size is \(O(L)\). The lower bound for the real averaged sum therefore stays a fixed positive proportion of the sieved ideal weight, which has size \(H(\log\log N)^{-1+o(1)}\). The Mellin upper bound includes the Euler deletions at norms at most \(t\), costing \(\exp(O_\ell(\sqrt t))=N^{o(1)}\); its conductor is at most \(O_\ell(N^{2d\kappa})\). It is smaller by a fixed power of \(N\), a contradiction. There can only be one \(D\) in the window, and the arithmetic count gives the assertion.

## The \(\exp(K(\log N)^2)\) scale for structured kernels at a fixed shift

Now keep one integer \(A=c\ne0\) fixed. For \(K<1/(2d\log2)\), the number of rows in \([N,2N]\) with \(D\le\exp(KL^2)\) and all rational prime factors of \(D\) at most \(N^C\), for any fixed \(C\), is \(o(N)\). More generally, choose \(0<B<1\), \(u,\gamma,\epsilon>0\) small enough that
\[
 2dK\log2 < B(1-u-d\gamma-3\epsilon),\qquad H=\exp(BL^2/\mathcal L).
\]
It suffices that \(R_D^d\le H^{1-\epsilon}\), where \(R_D\) is the product of the rational prime factors of \(D\) exceeding \(H^\gamma\); the count is then \(N^{B+o(1)}\).

Use the characters of \(c/D\). By the local principal-unit argument, their entire conductors (including the possible wild primes) are supported above rational primes \(>N\) for large \(N\). In the following, all ideal norms are absolute norms. A cross-character's primitive conductor \(\mathfrak q\) has norm at most \(\exp(2dK L^2)\), and its imprimitive omissions and conductor together involve \(O_K(L)\) distinct prime ideals. The archimedean coordinate space is the Minkowski lattice written in an integral basis. Every ideal lattice and its dual have bounded shape after normalizing the covolume: write the ideal as a scalar times a fixed ideal-class representative, then balance the scalar using Dirichlet's unit lattice. The resulting archimedean rotation and positive dilation distort the fixed coordinate norm by only bounded constants after normalization.

Use a product Gaussian \(w_H\) in the integral coordinates of scale \(H^{1/d}\), and character vectors \(w_H^{1/2}(\alpha)\chi_D((\alpha))\) on nonzero integral \(\alpha\). Among \(N\)-smooth ideals of norm \(\le H/C_K\) choose a most populous class and multiply by a fixed integral representative of its inverse class, with \(C_K\) larger than its norm. The products are distinct smooth principal ideals: the extra prime ideals have norm \(\le N\) eventually and all such primes have trivial character. Choose one balanced generator of each. On these generators the squared norm of the test vector \(w_H^{1/2}\) is \(\gg H\rho(\log H/L)\), and so is its inner product with every character vector. Diagonals are \(O(H)\). It suffices to prove cross-correlations \(H\exp(-\omega(L))\).

For \(N\mathfrak q\le H^\gamma\), Gaussian Poisson suffices. A primitive nontrivial finite ray character on elements of an integral ideal \(\mathfrak a\) coprime to \(\mathfrak q\), extended by zero at its conductor primes, is periodic modulo \(\mathfrak a\mathfrak q\); the primitive Gauss sum on \(\mathfrak a/\mathfrak a\mathfrak q\) has zero coefficient zero and other coefficients bounded by \(\sqrt{N\mathfrak q}\). The zero coefficient vanishes because the residue character is nontrivial. Poisson bounds the absolute sum by \(O(\sqrt{N\mathfrak q})\): the nonzero frequency Gaussian piece is \(O(N\mathfrak a\,N\mathfrak q/H)\) by the uniform dual-lattice shape, also for a ratio below one by exponential decay, and its prefactor is \(O(H/(N\mathfrak a\sqrt{N\mathfrak q}))\). Expansion of the imprimitive omissions costs \(\exp(O(L))=H^{o(1)}\), giving the required saving.

For the remaining conductors keep a terminal ideal \(\mathfrak q_0\) containing all prime ideals over rational \(p>H^\gamma\) dividing \(\mathfrak q\), if any. Its norm is then at most \(H^{2-2\epsilon}\) and at least \(H^\gamma\). If there are none, choose a product of conductor primes just above \(H^\gamma\); its norm is at most \(H^{(d+1)\gamma}\). Pack the other factors into coprime ideals \(\mathfrak d_j\) of norm at most \(H^{1-u-2\epsilon}\), with every nonfinal block exceeding \(H^{1-u-d\gamma-2\epsilon}\). This needs at most \(s=2dK\mathcal L/[B(1-u-d\gamma-2\epsilon)]+O(1)\) blocks, hence \(2^s\le L^\theta\) for some \(\theta<1\). Multiply each block by a fixed inverse-class ideal and choose a balanced generator \(a_j\) of the product. The extra fixed primes are coprime to the variable terminal modulus once \(N\) is large. Thus translations by \(a_j h_j\) are zero modulo the removed block, but \(a_j\) is a unit at terminal primes.

For an indicator of an integral coordinate box with sides \(O(H^{1/d}\log H)\), apply successive Cauchy–Schwarz shift averaging with \(h_j\) in full integral coordinate boxes of volume \(H^u\). The lengths of translations are \(O(H^{(1-2\epsilon)/d})\); intersections of translates are still coordinate boxes. The differencing shifts are differences of two uniform box variables, with point weights \(O(H^{-u})\) in a symmetric box of the same order. Send the zero-shift contribution \(O(H^{-u})\) to the error. After normalization by \(H\), the successive square roots retain only a fixed power of \(\log H\) in front (each application costs at most a fixed power and the rooting powers add geometrically). Removed primitive and imprimitive factors become exact zero indicators, each excluding at most \(2^s\) residue classes at one prime ideal. Expand them only at the terminal stage, in \(\exp(O(L\mathcal L))=H^{o(1)}\) arithmetic progressions. This expansion works at distinct prime ideals above the same rational prime by the ideal CRT.

At a terminal prime ideal with residue characteristic \(p>N\), the signed cube polynomial is an \(\ell\)-th power if and only if some shift is zero in that residue field. In fact its root multiplicities modulo \(\ell\) are encoded by the product \(\prod_j(1-[a_jh_j])\) in the additive group algebra in characteristic \(\ell\). If all shifts are nonzero, choose an \(\mathbb F_p\)-linear functional not vanishing on any of them, possible as there are \(s<p\) forbidden hyperplanes. Evaluating at the corresponding additive character valued in \(p\)-th roots of unity in characteristic \(\ell\) is nonzero. Conversely a zero shift pairs the opposite exponents. For any prescribed product \(\mathfrak b\mid\mathfrak q_0\) of bad primes, assign each prime ideal to one vanishing shift. A nonzero box difference lies in an assigned ideal \(\mathfrak c\) with probability \(O_K(1/N\mathfrak c)\): if \(N\mathfrak c\gg H^u\) there are no nonzero points, and otherwise the uniform lattice shape gives \(O_K(H^u/N\mathfrak c)\) points. This works for products of different prime ideals above an identical rational prime. The mean bad-prime penalty in mixed Weil completion is therefore at most
\[
 C_K^s\prod_{\mathfrak p\mid\mathfrak q_0}
               (1+s/\sqrt{N\mathfrak p})=H^{o(1)}.
\]
The good-prime degree factors \((C2^s)^{\omega(\mathfrak q_0)}\) are also \(H^{o(1)}\).

For completeness, in a terminal progression \(\alpha\equiv r_0\bmod\mathfrak a\), smooth its ambient coordinate box on width \(H^{1/d-\sigma}\) for sufficiently small fixed \(\sigma>0\). The boundary error is \(O(H^{1-\sigma}(\log H)^{O(d)})\) using the ambient integral lattice, regardless of the progression. Finite Fourier on \(\mathfrak a\mathfrak q_0\) and Poisson on its dual lattice bound the smoothed sum by the mixed complete bound times
\[
 H^{O_d(\sigma)+o(1)}
                  \left(\frac{H}{N\mathfrak a\,N\mathfrak q_0}+1\right).
\]
Indeed the complete sum on the progression is a twist on \(\mathfrak q_0\) by CRT. Convolution smoothing gives Fourier bound \(H(\log H)^{O(d)}(1+H^{1/d-\sigma}|\xi|)^{-J}\); summing over the uniformly shaped dual lattice gives the stated factor for \(J>d\). At a nonsquare rational function cancel multiples of \(\ell\) in the root multiplicities, costing at most \(2^s\) excluded roots in the mixed Weil estimate. Average the complete bounds using the bad-prime penalty. After normalization the resulting terms are \(H^{O_d(\sigma)+o(1)}((N\mathfrak q_0)^{-1/2}+\sqrt{N\mathfrak q_0}/H)\). The two terminal-size margins and small \(\sigma\) make these power savings, even after summing the \(H^{o(1)}\) progression terms. The same holds for a Gaussian by integrating coordinate boxes (truncate sides at \(H^{1/d}\log H\)). Rooting through the \(s\) differencing stages gives the required \(H\exp(-\omega(L))\) cross estimate. Finally \(H\rho(\log H/L)=H N^{-B+o(1)}\); the ideal test and the arithmetic per-kernel count give the claimed \(N^{B+o(1)}\) rows. This variant does not remove the rough-part hypothesis.
