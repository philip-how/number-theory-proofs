# A common prime-square multiplier realizes arbitrary finite square-owner masks

AI-assisted proof note, 22 December 2026. This is a **barrier theorem for a relaxed factorial family**, not a result about the actual multiplier \(t=1\) and not a fixed-shift squarefree-infinitude solution. It identifies a precise limitation of arguments relying only on finitely many factorial recurrence relations, small-prime valuations and squareclasses.

Fix a positive squarefree integer \(c\) and arbitrary finitely many distinct rows \(n_1<\cdots<n_k\), with \(n_{\min}\ge\max(2c,3)\). Put \(N_i=n_i!/c\). Choose finite disjoint sets of primes \(P_i\) greater than all the rows, satisfying
\[
 \left(\frac{-N_i}{p}\right)=1,\qquad p\nmid N_i-N_j\ (j\ne i),
                            \qquad p\in P_i,
\]
and prescribe exact depths \(m_{i,p}\ge2\). Such primes can be chosen arbitrarily far out by the quadratic splitting condition, avoiding finitely many primes. Write \(A_i=\prod_{p\in P_i}p^{m_{i,p}}\) with the empty product one.

There is a fixed reduced arithmetic progression \(t\equiv r\bmod M\) such that a positive proportion of the primes in it have **all**
\[
             Q_i(t)=\frac{N_i t^2+1}{A_i}
\]
squarefree integers coprime to the prescribed prime factors and to \(c\). In fact their count up to \(T\) is asymptotic to
\(\delta\,\operatorname{Li}(T)/\varphi(M)\), for an explicit convergent positive local product \(\delta\). Consequently
\[
                       t^2 n_i!+c = c A_i Q_i(t)
\]
has exactly the prescribed repeated prime factors and depths, every other prime occurring once. In particular any finite mask of squarefree versus nonsquarefree rows, with one distinct singleton owner at each designated bad row, is realized by one common prime-square multiplier \(t^2\).

For large prime \(t\), this modification preserves the full recurrence between scaled factorial rows, every original valuation at every prime at most \(n_{\max}\), and the squareclasses of the original factorials. It adds only one extra prime, of exponent two, to their factorization. Thus none of those finite invariant data by themselves forces squarefree or nonsquarefree behavior of the scaled shifted rows. The exact smooth factorial coefficient and its initial value remain essential.

## 1. Local conditions and the prime progression

For every prescribed \(p\in P_i\), choose a unit root of \(N_i t^2+1\) modulo \(p^{m_{i,p}}\) by simple-root Hensel lifting. Choose one of its next lifts for which the valuation is exactly \(m_{i,p}\). For other rows \(j\), the reduction modulo \(p\) of their numerator is \((N_j-N_i)t^2\ne0\), by the specified exclusions.

For any prime \(\ell\le n_{\min}\), all \(N_i\) are divisible by \(\ell\), so there is no root; require \(t\equiv1\bmod\ell\), or any fixed higher power if desired. For \(n_{\min}<\ell\le n_{\max}\), choose a unit residue modulo \(\ell^2\) avoiding all roots of \(N_i t^2+1\). Only rows with \(n_i<\ell\) can contribute roots, and each contributes at most two. Thus the number of forbidden unit residues is at most \(2(\ell-n_{\min})<\varphi(\ell^2)\), so such a residue exists. Apply simultaneous CRT with the prescribed owner conditions. This gives the reduced progression modulo \(M\), and the quotient \(Q_i(t)\) has no square divisor at the primes of \(M\). At prescribed primes the valuations have been removed exactly.

For any unprescribed prime \(\ell\nmid M\), let \(u_\ell\) count the unit residues modulo \(\ell^2\) failing at least one of the squarefree tests. The same root argument gives \(u_\ell\le 2\min(k,\ell-n_{\min})\), and each local fraction \(1-u_\ell/\varphi(\ell^2)\) is positive. Consequently
\[
                   \delta=\prod_{\ell\nmid M}
                               \left(1-\frac{u_\ell}{\varphi(\ell^2)}\right)>0.
\]
For every fixed cutoff \(y\), CRT and the prime number theorem in fixed reduced progressions give the asymptotic with the finite product \(\delta_y\) for the primes \(t\) passing all tests at \(\ell\le y\). We now justify the limit by an elementary large-square tail estimate.

## 2. A prime squarefree sieve for these fixed quadratics

All \(N_i,A_i,M,k\) are fixed while \(T\to\infty\). Take \(y\) larger than every prime dividing \(M\).

For \(y<\ell\le T^{1/3}\) and a given \(i\), at most two residue classes modulo \(M\ell^2\) can give \(\ell^2\mid Q_i(t)\) in the chosen progression. They are reduced classes: if \(\ell\mid t\), the numerator is 1 modulo \(\ell\). Brun–Titchmarsh bounds their total prime count by
\[
                       O_{M,k}\left(\frac{T}{y\log T}\right).
\]
For \(T^{1/3}<\ell\le T^{2/3}\), count integers instead of primes. There are at most two root classes modulo \(\ell^2\) for each \(i\), so
\[
            O_k\left(\sum_{T^{1/3}<\ell\le T^{2/3}}
                                (T/\ell^2+1)\right)
                            =O_k(T^{2/3}).
\]

For \(\ell>T^{2/3}\), write \(Q_i(t)=h\ell^2\), where \(h\ll_{N_i,A_i} T^{2/3}\). The defining equation becomes
\[
                (N_i t)^2-N_i A_i h\ell^2=-N_i.
\]
If \(N_i A_i h\) is not square, consider the real quadratic field \(K=\mathbb Q(\sqrt{N_i A_i h})\). The integral element
\(\alpha=N_i t+\ell\sqrt{N_i A_i h}\)
has norm \(-N_i\) and lies in the real interval \(1\le\alpha\ll_{N_i}T\). Its principal ideal is among \(O_{N_i}(1)\) ideals of norm \(N_i\), uniformly over quadratic \(K\): there are at most two prime ideals over each rational prime. For each ideal, its generators differ by units. The ratio of successive positive absolute values in a real quadratic unit orbit is at least the golden ratio (use the integral trace and norm \(\pm1\) of a unit). Thus only \(O(\log T)\) generators can lie in the indicated interval, uniformly in \(h\); taking the trace recovers \(t\). If \(N_i A_i h\) is square, the difference-of-squares factorization of \(-N_i\) gives \(O_{N_i}(1)\) possibilities directly. Summing over \(h\) and the finite row set bounds the large-square tail by \(O_{N_i,A_i,k}(T^{2/3}\log T)=o(T/\log T)\).

Taking \(T\to\infty\) and then \(y\to\infty\) proves the asserted positive asymptotic, and the mask, without any conjecture about squarefree values of polynomials at primes.

## 3. Simultaneous shifts and shared-owner patterns

The same theorem holds simultaneously for any fixed finite menu of positive squarefree shifts \(\mathcal C\), with all fixed rows \(n\ge2\max\mathcal C+3\). Normalize each label separately by \(N_{n,c}=n!/c\). These integers are all distinct across labels: at different rows the factorial ratio exceeds the ratio of any two fixed shifts. The prescribed disjoint primes can therefore be chosen away from all their differences.

For the local root bound, at most \(|\mathcal C|(\ell-n_{\min})\) labels can have \(n<\ell\). Since \(|\mathcal C|\le\max\mathcal C<n_{\min}/2\), twice this number is strictly below \(\varphi(\ell^2)\), while all smaller primes divide each normalized factorial. Thus the same CRT and prime-squarefree sieve apply to the entire finite label collection with a single common prime \(t\).

Disjoint ownership is only a convenience for arbitrary prescriptions. More generally shared primes may be prescribed with compatible exact depths across the labels (including valuations zero and one), provided a unit residue exists at every prescribed modulus of depth one above the maximal prescribed valuation. The same proof realizes all those local depths with no extra repeated factors. This is a local-to-global sufficiency statement in the *scaled* family.

For example, at an odd prescribed prime \(p\), take a reference label \(I\) of maximal depth \(e>0\). For another label with prescribed depth \(m_j<e\), the exact necessary and sufficient transfer condition at a reference root is \(v_p(N_j-N_I)=m_j\); for \(m_j=e\) the difference must be divisible by \(p^e\), and one must choose a lift of the common root modulo \(p^{e+1}\) which avoids the higher-valuation root for every such label. These follow by subtracting the two normalized outputs; the multiplier is a \(p\)-unit. The multiple-label local criterion can be checked directly before applying CRT.

## 4. What this does and does not rule out

No bound on the multiplier independent of the requested owners is possible: choose a prescribed splitting prime above \(\sqrt{N_i T^2+1}\) to rule out all multipliers at most \(T\). Nor can a nontrivial multiplier preserve **both** exact original valuations at every prime at most \(n_{\max}\) and the full requirement of being \(n_{\max}\)-smooth, since it would then have no prime factors at all.

Thus the theorem identifies the limitation of arguments using just the original small-prime valuations, squareclasses, roughness, and finite factorial recurrence constraints while discarding the exact smooth coefficient and anchor. It does not contradict any argument genuinely using the exact factorial \(n!\), its full smoothness, or its actual height. In particular it neither proves nor refutes property P for the factorial family.


## 5. Signed shift menus and a growing-row quantitative version

Allow a fixed menu of nonzero signed squarefree shifts \(c\), of size \(s\), and take every row \(n\ge\max(3,2\max|c|,2s)\). Write \(N=n!/|c|\), \(\sigma=\operatorname{sgn}(c)\), and replace the normalized shifted polynomial by \(Nt^2+\sigma\). The signed coefficients \(\sigma N\) are distinct, so the same prescribed disjoint-owner choices and shared-owner criterion apply to those coefficients. The number of unit roots at any unprescribed prime is still at most \(2s(\ell-n_{\min})<\varphi(\ell^2)\). In the final tail argument the norm is \(-\sigma N\); the ideal-count and unit-spacing bounds are unchanged. Thus a common prime multiplier realizes simultaneous masks for both signs.

There is also a limited uniform height result. Fix \(0<\varepsilon<1/2\) and let \(T\to\infty\), with the row maximum
\[
                 n_{\max}\le (1-2\varepsilon)\frac{\log T}{\log\log T}.
\]
By Stirling \(N\le T^{1-\varepsilon}\) for every label for sufficiently large \(T\). Suppose there are \(O(\log T)\) labels, as holds for all rows beneath this cutoff and a fixed shift menu. For the medium-square estimate use \(T^{1/3}<\ell\le T^a\), where \(a=1-\varepsilon/4\); the bound per label is \(O(T^a+T^{2/3})\). For \(\ell>T^a\), the quotient \(h\) in the norm equation satisfies \(h\le 2T^{1-\varepsilon/2}\). Uniformly, \(\tau(N)^2=T^{o(1)}\), and there are \(O(\log(NT))=O(\log T)\) generators per ideal, so the total large-square tail per label is \(T^{1-\varepsilon/2+o(1)}\). The total over all labels is still a power saving relative to \(T/\log T\).

Without prescribed owners no arithmetic progression is needed. For primes \(t>n_{\max}\) the old valuations are preserved automatically. For large \(n\) only exterior primes \(\ell>n\) can be repeated factors in \(Nt^2+\sigma\). Brun–Titchmarsh in the at most two unit classes modulo \(\ell^2\), for \(\ell\le T^{1/3}\), bounds the fraction of prime multipliers spoiling any row in \([A,B]\) by
\[
   O_s\left(\sum_{A\le n\le B}\frac1{n\log n}\right)
                           + T^{-\varepsilon/5+o(1)}.
\]
In particular if \(A\to\infty\), \(B=2A\le n_{\max}\), then a fraction \(1-O_s(1/\log A)\) of all prime \(t\le T\) makes **every** shifted scaled row squarefree. The lower bound is for the scaled rows only.

For a fixed number of labels and prescribed distinct moderate owner primes \(p\le n_{\max}^C\), with fixed depths and satisfying the stated splitting and avoidance assumptions, the reduced Hensel modulus is polylogarithmic in \(T\). Omit the original factorial-prime restrictions, which hold automatically for prime \(t>n_{\max}\). Siegel–Walfisz gives the main prime progression count uniformly. Brun–Titchmarsh in that progression combined with an unprescribed squared prime bounds the small-square tail relative to its prime count by \(O(1/(n_{\min}\log n_{\min}))\); the power-saving medium and large tails above remain negligible. Thus when \(n_{\min}\to\infty\) almost every prime in that Hensel progression realizes the prescribed masks with no extra squares. This gives a multiplier at most \(\exp(C_\varepsilon n_{\max}\log n_{\max})\) for such supplied moderate owners (choose \(T\) with a sufficiently large constant). It does not prove that suitable prescribed primes of moderate size always exist, or give an actual result at \(t=1\).
