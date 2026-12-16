# Growing character differencing for small factorial square kernels

*AI-assisted proof note. This improves the near-root cutoff for a specified prime-factor shape of the squareclass conductor. It does not assert that every actual squareclass has that shape, or address intermediate square factors.*

Put \(L=\log N\), \(\ell=\log\log N\). Fix \(0<B<1\), \(0<u<1\), \(\gamma>0\), and \(K>0\) with
\[
 2K\log 2<B(1-u-\gamma).
 \tag{1}
\]
Set \(M=\lceil\exp(BL^2/\ell)\rceil\). Let \(\delta>0\) be sufficiently small and fixed. The number of triples \((n,A,D)\) with
\[
 N\le n\le 2N,\quad 0<|A|,\quad D>0\text{ squarefree},\quad
 n!+A=D y^2,\quad |A|D\le \exp(KL^2)
 \tag{2}
\]
is at most \(N^{B+o(1)}\) **among the triples** for which the product of the primes of \(S=\operatorname{sf}(AD)\) exceeding \(M^\gamma\) is at most \(M^{(1+u)/2-\delta}\). Here \(\operatorname{sf}\) denotes the signed squarefree part, and products of primes of \(S\) are taken over \(|S|\). In particular for every fixed \(C>0\), if all primes of \(S\) are at most \(N^C\), the range is \(|A|D\le\exp(K(\log N)^2)\) for any \(K<1/(2\log2)\), with \(o(N)\) exceptional triples. Compare the [shape-free Burgess cutoff](factorial-kernel-wide-character-gram.md), which has a smaller principal scale.

## Arithmetic reduction and the smooth test vector

Let \(Y=\lfloor N/(C_1 L^2)\rfloor\) with \(C_1\) a sufficiently large fixed constant. For every \(p\le Y\), \(v_p(n!)>v_p(A)+3\). The equation in (2) forces parity of \(v_p(A)\) and \(v_p(D)\) to agree. On dividing out the common valuation, the remaining unit is a square modulo \(p\) for odd \(p\), and modulo 8 for \(p=2\). Thus \(S\equiv1\bmod8\) and the primitive quadratic character \(\chi_S\) has conductor \(|S|\), with all its prime factors \(>Y\), and \(\chi_S(p)=1\) for every \(p\le Y\).

There are only \(O(L^3)\) triples per fixed \(S\) in (2). Here is the arithmetic Gram argument, also explaining why enlarging the original cutoff from \(O(L^2/\ell)\) to \(O(L^2)\) in log size causes no loss. Write \(x_i=n_i!/A_i\), \(D_iA_i=S b_i^2\), and \(z_i=D_i y_i/(S b_i)\), so \(S z_i^2=1+x_i\). Work in blocks \([t,t+H]\), \(H=\lfloor cN/\log N\rfloor\) with \(c>0\) small. For each prime in \(t!\) use its valuation times \(\log p\) as a weight. If the prime has adequate valuation beyond \(v_p(A_i)\), then it is split (or \(S=1\)); fix one local square root of \(S\) at each such prime, and label \(z_i\) by its sign branch. At any prime with insufficient depth assign either sign. For two distinct labels \(x_i\ne x_j\), the total weight of equal signs is at most
\[
 \log |B_{ij}(z_i-z_j)|+O(L^2),
\]
and that of opposite signs is at most the analogous expression with \(z_i+z_j\), where \(B_{ij}\) clears their rational denominators and \(\log B_{ij}=O(L^2)\). Indeed the appropriate sum or difference has valuation at least \(v_p(t!)-\max(v_p(A_i),v_p(A_j))\) at an adequate odd prime and loses at most one at 2. The total weight of inadequate primes is bounded by \(O(\log|A_i A_j|+1)\): at odd primes no excess beyond depth \(v_p(t!)>v_p(A_i)\) is needed for the sign argument, and 2 has ample depth. Each nonzero numerator has log magnitude at most \(\frac12\log((t+H)!)+O(L^2)\). Since the two weights sum to \(\log(t!)\), the absolute dot product of the weighted sign vectors is at most \(H\log(2N)+O(L^2)\). Orient all sign vectors the same way at 2, where the weight is \(\gg N\). For small \(c\), their pairwise absolute dot products are at most half that coordinate's squared magnitude. Project the sum to that coordinate and compare with its squared norm: there are \(O(\log N)\) inequivalent vectors per block. There are \(O(\log N)\) blocks, and a label \(n!/A\) repeats at only \(O(L)\) indices by factorial growth and \(\log|A|\le KL^2\); at fixed \(n\) the label fixes \(A,D\). This proves the per-class count, including \(S=1\).

Use the vector on integers \(j\le M\) indicating \(Y\)-smooth integers, with squared norm \(V=\Psi(M,Y)\). Its inner product is exactly \(V\) with each character. The [Hildebrand smooth-number estimate](https://doi.org/10.1016/0022-314X(86)90013-2) and [de Bruijn's Dickman asymptotic](https://tenenb.perso.math.cnrs.fr/PPP/Diff-diff_eqns.pdf) give \(V/M=\exp(-(B+o(1))L)\). It will suffice to show that for any two distinct useful characters the off-diagonal entry is \(M\exp(-\omega(L))\), with \(\omega(L)/L\to\infty\). If there are \(J\) characters then
\[
 J V^2\le (M+(J-1)M e^{-\omega(L)})V
\]
and \(J\le (1+o(1))M/V\). The arithmetic factor \(O(L^3)\) is harmless.

## Factorization into shift moduli

The product of two distinct characters is induced from a nonprincipal primitive quadratic character \(\chi\) with odd squarefree conductor \(q\le\exp(2KL^2)\), times the indicator of coprimality to the squarefree product \(g\) of their shared primes. The two moduli are coprime. Each prime in either modulus is \(>Y\), and \(\omega(qg)=O(L)\), where \(\omega(qg)\) counts distinct prime factors.

Set \(U=\lfloor M^u\rfloor\). Let \(q_0\mid q\) contain all primes \(>M^\gamma\) surviving in \(q\). Their product is at most \(M^{1+u-2\delta}\). If \(q<M^{\delta_0}\) for some small fixed \(\delta_0>0\), expand coprimality to \(g\) and apply Pólya–Vinogradov on each progression; the normalized total is \(M^{-1+\delta_0/2+o(1)}\). Otherwise add primes at most \(M^\gamma\) to \(q_0\) if necessary, just until \(q_0\ge M^{\delta_0}\). The resulting \(q_0\) satisfies
\[
 M^{\delta_0}\le q_0\le M^{1+u-\delta_1}
\]
for some fixed \(\delta_1>0\), by taking \(\delta_0\) small and using \(\gamma<1-u\). Pack the remaining primes into pairwise coprime blocks \(d_1,\ldots,d_s\) of size at most \(M^{1-u-\eta}\), for a sufficiently small fixed \(\eta>0\). Greedy packing ensures each nonfinal block exceeds \(M^{1-u-\eta-\gamma}\). It follows that
\[
 s\le\frac{2K\ell}{B(1-u-\eta-\gamma)}+O(1).
 \tag{3}
\]
The shifts \(h_j d_j\), \(1\le h_j\le U\), are at most \(M^{1-\eta}\).

## Repeated differencing and collisions

For a current function \(f\) supported in an interval of length at most \(M\), extend it by zero. Cauchy applied to \(U\sum_x f(x)=\sum_x\sum_{h=1}^{U}f(x+hd_j)\) gives
\[
 \left(M^{-1}|\sum f|\right)^2
 \le \frac2U+\frac4U\sum_{h=1}^{U}
       M^{-1}\Big|\sum_x f(x)\overline{f(x+hd_j)}\Big|
\]
when \(|f|\le1\). The union of the shifted supports has length at most \(2M\). At each step the character on \(d_j\) disappears because the shifted arguments agree modulo \(d_j\); its factors \(|\chi_{d_j}|^2\) are exact coprimality indicators and are kept. The surviving support is an intersection of intervals of length at most \(M\). After \(s\) steps the terminal character on \(q_0\) is applied to the product of the linear factors
\[
 X+\sum_{j=1}^s \epsilon_j h_j d_j,\quad \epsilon_j\in\{0,1\}.
\]
The removed and shared primes contribute indicators each excluding at most \(2^s\) residue classes. Jensen converts the successive inequalities to a bound by a fixed constant times \((U^{-1}+E)^{1/2^s}\), where \(E\) is the average terminal normalized sum in absolute value. The constant is independent of \(s\): at each step \(A_{j-1}+U^{-1}\le 3(A_j+U^{-1})^{1/2}\) for the averaged normalized values \(A_j\), and the powers of 3 sum geometrically.

Call \(p\mid q_0\) bad if two distinct subsets give the same shift modulo \(p\). The Weil bound for prime mixed character sums, with CRT, bounds every complete additive twist by
\[
 W_h=(C2^s)^{\omega(q_0)}\sqrt{q_0}
                 \prod_{p\mid q_0,\ p\ {\rm bad}}\sqrt p ,
\]
using the trivial bound at bad primes. For a specified divisor \(a\mid q_0\), certify that all its primes are bad by choosing one differing pair at each, at most \((4^s)^{\omega(a)}\) choices. Assign each prime to the largest index at which the pair differs. The assigned primes form disjoint moduli \(a_j\) with product \(a\); for given earlier shifts the CRT condition determines one residue for \(h_j\bmod a_j\). Backward iteration of these uniform counting bounds gives probability at most \(\prod_j\min(1,1/a_j+1/U)\). If every \(a_j\le U\) this is at most \(2^s/a\); otherwise it is at most \(2/U\). Expansion of the expected bad-prime weight now gives
\[
 \begin{aligned}
 {\mathbb E}\prod_{p\ {\rm bad}}\sqrt p
 &\le 2^{s+1}\left(\prod_{p\mid q_0}(1+4^s/\sqrt p)
          +U^{-1}\prod_{p\mid q_0}(1+4^s\sqrt p)\right)\\
 &\le M^{o(1)}(1+\sqrt{q_0}/U).
 \end{aligned}
\]
Here \(s=O(\ell)\), \(\omega(qg)=O(L)\), and \(L\ell=o(\log M)\). This controls the weighted cost of many collisions, not just the probability of a single collision.

## Completion with the exact indicators

Expand the indicator at each removed or shared prime as one minus the sum of its forbidden residues. For a selected product \(d\) of these primes there are at most \((2^s)^{\omega(d)}\) progressions, of step \(d\) coprime to \(q_0\). Additive Fourier completion on each gives a terminal sum bounded by \(O((M/(d q_0)+\log(2q_0))W_h)\): use complete periods on the progression and the standard Fourier bound for the incomplete period. Sum the main progression weights with \(\prod(1+2^s/p)=1+o(1)\); the boundary term costs at most \((1+2^s)^{\omega(qg)}=M^{o(1)}\). By the collision estimate,
\[
 E\ \le\ M^{o(1)}
 \left(q_0^{-1/2}+U^{-1}+\sqrt{q_0}/M+q_0/(MU)\right)
 \ \le\ M^{-c_2}
\]
for some fixed \(c_2>0\). Keeping the exact indicators until this step avoids rooting accumulated local deletion errors at the earlier differencing stages.

By (1), (3), and the choice of \(\eta\), \(2^s\le L^{1-c_3}\) for a fixed \(c_3>0\). Hence the normalized original correlation is \(O(\exp(-c_4\log M/2^s))=\exp(-\omega(L))\). The Gram argument proves the theorem.

## Two useful parameter variants

**Packing by size.** For a fixed integer \(k\ge1\), the inequalities \(\gamma<(1-u)/k\) and \(2K\log2<B(1-u)k/(k+1)\) may replace (1). To see this, put \(a=1-u-\eta\), and for each \(j=k,\ldots,J-1\) group primes of logarithmic size in \((a/(j+1),a/j]\), in batches of \(j\). A full batch has weight at least \(aj/(j+1)\) and at most \(a\); keep at most one remainder block for each band. For the primes at most \(M^{a/J}\) use ordinary greedy packing. Taking fixed \(J\ge k+1\) gives a loss of only \(O(J)\) blocks and replaces the denominator \(1-u-\eta-\gamma\) in (3) by \(a k/(k+1)\).

**One prescribed, much larger shift.** For any fixed \(0\le\beta<1\), fix one nonzero \(A=A(N)\) with \(\log |A|\le N^\beta\). Put \(Y=\lfloor c_\beta N^{1-\beta}\rfloor\) with a sufficiently small fixed positive constant. Write \(A_0=\operatorname{sf}(A)/g_0\), where \(g_0\) is the product of its prime factors at most \(Y\). Every actual squarefree cofactor has \(D=g_0 R\) with \(R\) free of primes up to \(Y\). Since \(\operatorname{sf}(A D)=\operatorname{sf}(A_0 R)\equiv1\bmod8\), \(R\equiv A_0\bmod8\). Choose the fixed sign \(\nu\) so that \(\nu R\equiv1\bmod4\). The primitive character of \(\nu R\) has conductor \(R\) and equals the fixed character of \(\nu A_0\) at every prime through \(Y\). Replace the smooth indicator above by that indicator times the fixed character on its support; norms and inner products are unchanged. The conductor cost is now only \(\log R\le\log D\), not the log size of \(A\). The arithmetic Gram proof is still uniform because \(N^\beta=o(N)\), with only one label per index and at most \(O(L^2)\) indices per \(S\). Using \(M=\lceil\exp(B(1-\beta)L^2/\ell)\rceil\) proves the same structured count \(N^{B+o(1)}\) for \(\log D\le KL^2\), with \(B(1-\beta)\) replacing \(B\) on the right of the parameter inequalities. The prime-factor shape condition then applies to \(R\). The [Burgess version](factorial-kernel-wide-character-gram.md) likewise gives a shape-free \(o(N)\) count for this one shift and \(\log D\le kL^2/\ell\) with \(k<2(1-\beta)\), taking a correlation length of logarithmic size strictly between \(kL^2/(2\ell)\) and \((1-\beta)L^2/\ell\).

## Stronger terminal lemma: squares, not collisions

The same theorem holds with the rough-prime product bound improved to **\(M^{1-\delta}\)** per conductor. Moreover the analytic pair estimate applies to arbitrary odd squarefree conductors of the stated size, even with primes at most \(Y\). This gives a [larger-shift application](factorial-squareclass-exponential-shift-menus.md) with no restriction on the number of their prime factors.

The improvement is an exact observation about the terminal polynomial. At an odd prime \(p\), it is a square if and only if some shift \(h_jd_j\) vanishes modulo \(p\). One direction is pairing subsets on that index. In the other direction, encode the parity of multiplicities of subset sums by
\[
 \prod_{j=1}^{s}(1+T^{h_jd_j})\quad\text{in }\mathbb F_2[T]/(T^p-1).
\]
If none of the shifts is zero modulo \(p\), evaluation at a primitive \(p\)-th root in \(\overline{\mathbb F}_2\) is nonzero, so at least one root has odd multiplicity. Thus at every nonsquare prime the mixed Weil bound applies after canceling the even parts; the canceled zero values cost at most \(2^s\), absorbed in \(O(2^s\sqrt p)\). At a terminal prime the block \(d_j\) is coprime to \(p\), so the square condition is precisely \(p\mid h_j\) for some \(j\). To force all primes of \(a\mid q_0\) to be square primes, assign each to an index \(j\). Then each \(h_j\) must be a positive multiple of the product \(a_j\) of its assigned primes. Its probability is \(\lfloor U/a_j\rfloor/U\le1/a_j\), including \(a_j>U\). Thus
\[
 \mathbb E\prod_{p\text{ square prime}}\sqrt p
 \le \prod_{p\mid q_0}(1+s/\sqrt p).
 \tag{4}
\]
This avoids charging an entire prime whenever just two roots collide.

Small removed or shared primes are handled by truncating the indicator inclusion–exclusion. Choose \(\vartheta<1\) such that \(2^s\le L^\vartheta\), by (1) and (3). Let \(j_0=\lceil L^{1+\vartheta+\nu}\rceil\) with fixed \(0<\nu<1-\vartheta\). For forbidden-residue indicators \(f_p\in\{0,1\}\), the pointwise difference between their common avoidance indicator and its inclusion–exclusion sum through degree \(j_0-1\) is at most \(\sum_{|J|=j_0}\prod_{p\in J}f_p\). Each \(f_p\) has at most \(2^s\) residues. Averaged over the interval, the error is at most
\[
 \frac{(2^s\sum_{p\mid qg}1/p)^{j_0}}{j_0!}
     +M^{-1}\exp(O(j_0\ell))
 \ \ll\ \exp(-c j_0\ell)+M^{-1+o(1)}.
\]
The first term counts the normalized progression lengths; the second bounds all rounding errors, since even the crude \(\omega(qg)=O(L^2)\) suffices to count terms. We used \(\sum_{p\mid qg}1/p=O(\ell)\). The number of progressions in the retained sum is \(\exp(O(j_0\ell))=M^{o(1)}\), and their total main weight is at most \(\exp(O(2^s\ell))=M^{o(1)}\). The truncation errors remain \(\exp(-\omega(L))\) after the \(2^s\)-th root.

If \(q\le M^{\delta_0}\) for a small fixed \(\delta_0>0\), use this same truncation with \(s=0\) and Pólya–Vinogradov on the retained progressions; it gives normalized power saving without any divisor-count assumption on \(g\). For the other \(q\), if any primes \(>M^\gamma\) survive in \(q\), take their full product as \(q_0\). Then \(M^\gamma<q_0\le M^{2-2\delta}\), and it has a bounded number of prime factors. By (4) and completion, its averaged terminal contribution is at most \(M^{o(1)}(q_0^{-1/2}+\sqrt{q_0}/M)\), a power saving.

If none of these rough primes survives, choose \(q_0\) greedily only from primes \(\ge L^{2-a}\), for fixed small \(a>0\) with \(\vartheta<1-a/2\). The excluded smaller primes have total logarithmic weight \(O(L^{2-a})=o(\log M)\). Thus we can stop greedily just above \(M^{\delta_0/2}\); the overshoot is at most \(M^\gamma\), giving \(q_0\le M^{\delta_0/2+\gamma}<M\) for small \(\delta_0\). Now (4) costs \(q_0^{o(1)}\), and the Weil degree factor is at most
\[
 (C2^s)^{\omega(q_0)}\le q_0^{\vartheta/(2-a)+o(1)}
\]
with exponent strictly below \(1/2\). The main and completed boundary terms are again power savings. The removed moduli are packed just as before. This completes the improved pair estimate without assuming the primes dividing the conductors are themselves large. It still needs the stated bound on the product of the genuinely rough primes.
