# Odd-valuation primes beyond \(n+K\sqrt n\log n\) in shifted factorials

*AI-assisted proof note. Unconditional for each fixed nonzero integer shift. The prime may have odd valuation greater than one, and other primes may occur to even valuation.*

Let \(c\ne0\) be fixed and let \(G_c(K)\) be the set of \(n\) for which \(n!+c\) has a prime of odd valuation larger than \(n+K\sqrt n\log n\). Then:
- For \(K=0.806\), almost every starting point \(X\) has a positive fixed proportion of \(G_c(K)\) in \([X,X+\lfloor2.76\sqrt X\rfloor]\).
- The lower natural density of \(G_c(K)\) is positive for \(K=0.820\). This stronger averaged constant uses the joint Dickman law for consecutive integers.
- If either sign \(n!\pm c\) is allowed separately at each row, the same conclusion holds for \(K=2.059\), without the joint Dickman law.

Here density refers to the factorial index \(n\), not to primes. These results reach the larger \(\sqrt n\log n\) scale on a positive proportion, while the [earlier bound](factorial-odd-prime-distance-smooth-packing.md) preserves a stronger density-one assertion on a smaller scale.

## Smooth-step subspace

Use the [simultaneous power exclusion](factorial-short-window-power-class-matching.md#simultaneous-power-exclusion) at square depth. In \([X,X+H]\) write \(Q_n=(n!+c)/|c|\) and \(F_n=n!/|c|\). For every fixed \(\nu>0\), if \(H\asymp\sqrt X\), no nonzero binary vector on these rows of weight \(s\) with \(sH\le2(1-\nu)X\) gives simultaneous zero parity vectors for the two families \(Q,F\). Adding the starting endpoint or changing it by one does not affect the assertion with fixed \(\nu\).

Take \(H=\lfloor h\sqrt X\rfloor\) for a fixed \(h>0\). Put an edge \((m-1,m)\) for each \(H\)-smooth \(m\) between \(X+1\) and \(X+H\). There are \(L\) edges. An edge subset gives its binary boundary on the vertices. The map is injective since the graph is a forest, and a subset of \(w\) edges has boundary weight at most \(2w\). Thus, on edge bits, the kernel of the simultaneous parity map for \(Q,F\) has minimum distance greater than \((1-\nu)X/H\). On identifying it with its image among incident vertices, its minimum distance is greater than \(2(1-\nu)X/H\). If \(J\) denotes the number of adjacent pairs of selected edges, the number of incident vertices is \(V=2L-J\).

The \(F\)-contribution on the edge \(m\) is the parity class of \(F_m/F_{m-1}=m\). It is supported on primes at most \(H\), so costs at most \(\pi(H)=o(H)\) in rank. Every \(Q_n\) is coprime to all primes at most \(n\), for sufficiently large \(n\); hence removing \(Q\)-coordinates up to a threshold \(Z\) costs at most \(\pi(Z)-\pi(X)\). The remaining edge-map rank is no more than the rank of the remaining original row map, itself no more than the number of actual rows with a nonzero coordinate at some prime above \(Z\). Thus this procedure counts rows, not edges. Equivalently, choose independent original columns up to that rank and apply Hall to match them to distinct qualified primes.

Let
\[
 f(d)=
 \begin{cases}
 h_2(1/2-\sqrt{d(1-d)})&0<d<1/2,\\
 0&d\ge1/2,
 \end{cases}
\]
where \(h_2\) is binary entropy. By the [first McEliece–Rodemich–Rumsey–Welch bound](https://authors.library.caltech.edu/records/3mas1-6h321), a binary code of length \(U\) and relative distance \(d-o(1)\) has dimension at most \((f(d)+o(1))U\) if linear, with the Plotkin bound at and above \(1/2\). Apply this both to the edge kernel and to its image on incident vertices, and let \(\nu\) tend to zero. Their dimensions agree. When \(L/H=\rho+o(1)\), \(\rho=\rho(2)=1-\log2\), the resulting good-row bound divided by \(H\) is at least
\[
 E_h(J/H)-\frac{\pi(Z)-\pi(X)}H-o(1),
 \quad
 E_h(j)=\rho-\min\left\{\rho f\!\left(\frac1{\rho h^2}\right),
         (2\rho-j) f\!\left(\frac2{(2\rho-j)h^2}\right)\right\}.
 \tag{1}
\]
The asymptotic coding bounds are uniform here by a finite discretization of the possible relative distances, continuity, and monotonicity of the maximum code dimension.

## Local and averaged distances

The smooth-count hypothesis \(L/H=\rho+o(1)\) holds at almost all starts by [Matomäki–Radziwiłł, Corollary 6](https://annals.math.princeton.edu/wp-content/uploads/annals-v183-n3-p06-p.pdf). To use the moving threshold \(H\), sandwich it between \(X^{1/2-\epsilon}\) and \(X^{1/2+\epsilon}\) and use continuity of the Dickman function.

For the first assertion choose \(Z=X+H+K\sqrt{X+H}\log(X+H)\). Every prime above \(Z\) is beyond the required individual threshold for all rows in the window. In almost every window \((\pi(Z)-\pi(X))/H=K/h+o(1)\) by [Guth–Maynard, Corollary 1.4](https://arxiv.org/pdf/2405.20552). To apply its fixed-width statement on a dyad, sandwich \(Z-X\) using a finite grid of multiples of \(\sqrt Y\log Y\) for \(Y\le X\le2Y\), and then decrease the mesh. Discarding the incident-vertex bound leaves
\[
 e_h-\frac K h,\qquad e_h=\rho-\rho f\!\left(\frac1{\rho h^2}\right).
\]
At \(h=2.76\), \(e_h>0.29236\), so \(K=0.806\) leaves strictly positive slack.

For the averaged assertion use a fixed proportional bin \(Y\le X\le(1+\zeta)Y\) with \(H=\lfloor h\sqrt Y\rfloor\). By the [joint Dickman law](https://github.com/openai/math/blob/main/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf), the mean of \(J/H\) over these starts is \(\rho^2+o(1)\). This follows by double counting the adjacent \(H\)-smooth pairs: each interior pair contributes in \(H+O(1)\) starts, and the boundary error is \(O(H^2)\) before normalization. Fixed power thresholds just below and above \(1/2\) sandwich \(H\); natural density gives the same limit in any fixed proportional bin. Discarding the \(o(Y)\) starts where the one-variable smooth law fails changes the normalized mean by \(o(1)\).

Write \(b_h(j)=\rho-(2\rho-j) f(2/((2\rho-j)h^2))\). The function \(b_h\) is concave: \(v f(2/(vh^2))\) is the perspective of a convex function. On \(0<d<1/2\), put \(s=2\sqrt{d(1-d)}\); then
\[
 f''(d)=\frac{2}{(\log 2)s^3}
       \left[\log\frac{1+s}{1-s}-2s\right]>0 .
\]
The derivative tends to zero at \(d=1/2\), giving the convex extension there. Choose \(a\in[0,\rho)\) such that \(b_h(a)\ge e_h\) and \(b_h(\rho)=\rho\). The affine function through \((a,e_h)\) and \((\rho,\rho)\) is below \(E_h(j)=\max(e_h,b_h(j))\) on \([0,\rho]\): below \(a\) use the constant bound, and above \(a\) use concavity. Thus its average is at least
\[
                      e_h+\frac{\rho^2-a}{\rho-a}(\rho-e_h)-o(1).
\]
For \(h=2.8375,\ a=0.0418\), one has \(b_h(a)>0.28384>e_h\), and \(h\) times the last constant exceeds \(0.81819\).

Use the threshold \(Z=X+H+K\sqrt{(1+\zeta)Y+H}\log((1+\zeta)Y+H)\). By double counting each prime near a start and the ordinary prime number theorem in a fixed proportional bin, the mean of \((\pi(Z)-\pi(X))/H\) is at most \(K\sqrt{1+\zeta}/h+o(1)\); the \(H\) part contributes \(o(1)\). When counting good rows from the window totals, a row is counted in at most \(H+1\) windows, and the top \(H\) boundary rows can be removed at cost \(o(Y)\). Take \(\zeta\) sufficiently small, then sum consecutive fixed proportional bins to obtain the claimed lower natural density at \(K=0.818\).

## Opposite signs

For the paired conclusion use the single product label \((n!)^2-c^2\) at every row. The [paired-power support exclusion](factorial-paired-power-classes-wider-windows.md) gives kernel relative distance \(2/h^2-o(1)\) on the full \(H\)-row window, without any factorial auxiliary. The same cutoff removes at most \(K/h+o(1)\) in rank per row on almost all starts. A prime above the cutoff cannot divide both \(n!+c\) and \(n!-c\), since it is larger than \(2|c|\). Thus an odd valuation in the product is an odd valuation in one sign. At \(h=2.15\), \(h(1-f(2/h^2))>2.0597\), proving the stated paired cutoff.


### Two widths with the same prime budget

The averaged cutoff can be raised to \(0.820\) without changing any analytic input. At each start in the same proportional bin, take the two nested widths \(h_0\sqrt Y\) and \(h\sqrt Y\), with \(h_0=2.76\) and \(h=2.906\). Use the larger window's threshold \(Z\) for both. Both give lower bounds for the number of good rows **in the larger window**, and both pay the same prime budget; their maximum therefore pays it only once.

The short-window edge bound, before prime subtraction and divided by \(\sqrt Y\), is
\[
 A_0=h_0 e_{h_0}=0.80691435\ldots .
\]
The longer-window incident-vertex bound, on the same scale, is
\[
 A(j)=h\left(\rho-(2\rho-j)f\!\left(\frac2{h^2(2\rho-j)}\right)\right).
\]
It is concave, \(A(0.055)>0.80788>A_0\), and \(A(\rho)=h\rho\). Thus the affine line through \((0.055,A_0)\) and \((\rho,h\rho)\) is below \(\max(A_0,A(j))\). The averaged lower bound before the prime subtraction is
\[
 A_0+(h\rho-A_0)\frac{\rho^2-0.055}{\rho-0.055}
          =0.82009923\ldots .
\]
Paying \(K\sqrt{1+\zeta}+o(1)\) on this scale and passing to arbitrarily small proportional bins therefore gives lower natural density at least \((0.820099-K)/2.906\) for \(K<0.820099\). This refinement still uses only the long-interval joint Dickman law.
