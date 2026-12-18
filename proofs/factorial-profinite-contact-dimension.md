# Dimension of factorial square-contact profiles in the prime-coordinate model

*AI-assisted proof note. This is a metric statement about profinite coordinates. Ordinary integer shifts form a countable set in this model; no fixed shift is obtained from the dimension.*

Fix a depth \(e\ge2\). At each odd prime \(p\), allow all digits
\[
 \mathcal C_p=\{c\bmod p^{e+1}:p^2\nmid c\},\qquad
 b_p=|\mathcal C_p|=p^{e+1}-p^{e-1}.
\]
On \(\prod_{p>2}\mathcal C_p\), give two different sequences distance \((\prod_{q\le p}b_q)^{-1}\) if \(p\) is the last common initial prime coordinate, and distance \(1\) if they already differ at the first coordinate. Only odd primes enter products. This fixes the normalization: the entire space has Hausdorff dimension one.

For \(S\) a set of odd primes, require at every \(p\in S\) a contact of exact valuation \(e\) at some **late** row \(\lceil p/2\rceil\le n<p\). At every other prime \(p\notin S\), one may additionally require **no square contact at any row**, not only no contact at depth \(e\). Write \(U_{p,e}^{\rm late}\) for the size of the late factorial image modulo \(p^e\). Then the resulting Hausdorff dimension, with or without that extra avoidance, is
\[
 1-\limsup_{Y\to\infty}
 \frac{\displaystyle
 \sum_{\substack{p\in S\\p\le Y}}\big(e\log p-\log U_{p,e}^{\rm late}\big)}
 {\displaystyle(e+1)\sum_{\substack{p\le Y\\p>2}}\log p}.
 \tag{1}
\]
If \(S\) has relative logarithmic prime density \(\rho\), defined here as the limit of its share of \(\sum_{p\le Y}\log p\), the unconditional bounds are
\[
 1-\frac{e^2}{(e+1)^2}\rho
 \ \le\ \dim_{\rm H}\ \le\
 1-\frac{e-1}{e+1}\rho .
\]
In particular any specified sparse infinite set \(S\) of density zero can carry exact late contacts, with all other prime coordinates avoiding all square contacts, in a full-dimensional set. Such sets exist even for \(e\ge3\), when infinitely many depth-\(e\) contacts have Haar probability zero. Conversely the set with no square contacts anywhere also has full dimension, without deciding its Haar measure. If along \(S\) one eventually has \(U_{p,e}^{\rm late}=p^{1-o(1)}\), then the upper bound is an equality.

## Local alphabets and proof

At \(p\in S\), each distinct late unit residue modulo \(p^e\) gives \(p\) possible lifts of its negative. At least \(p-1\) and at most \(p\) of those lifts give exact valuation \(e\) at some representative row: any one representative forbids only its one depth-\(e+1\) lift. Distinct residues have disjoint lifts. Thus the local alphabet size \(a_p\) lies between \((p-1)U_{p,e}^{\rm late}\) and \(pU_{p,e}^{\rm late}\).

At \(p\notin S\) with avoidance imposed, the only possible contacts occur before \(2p\), since \(p^2\mid n!\) for every \(n\ge2p\) and \(c\) is locally squarefree. Each forbidden class modulo \(p^2\) removes \(p^{e-1}\) digits, and there are at most \(2p-1\) such classes from all these rows. Thus \(a_p/b_p=1-O(1/p)\). In particular every odd-prime alphabet is nonempty; for \(p=3\) the bound on forbidden classes is still below \(p^2-1\).

Write \(A_k=\prod_{i\le k}a_{p_i}\), \(B_k=\prod_{i\le k}b_{p_i}\), for the odd primes in their usual order. The dimension of any such digit product is
\[
 \liminf_{k\to\infty}\frac{\log A_k}{\log B_k}.
\]
The upper bound uses all \(A_k\) cylinders of diameter at most \(B_k^{-1}\) on a subsequence approaching the liminf. For the lower bound use independent uniform measure on the permitted digits. A cylinder has mass \(A_k^{-1}\); every set with nonzero diameter \(B_k^{-1}\) lies in such a cylinder. This is the usual mass bound, and finite initial alphabets do not change it. Substituting the two local estimates gives (1): all \(O(1/p)\) logarithmic errors are negligible against \(\sum_{p\le Y}\log p\). The [unconditional late image bound](factorial-residues-prime-power-girth.md) gives \(U_{p,e}^{\rm late}\gg (p/\log p)^{e/(e+1)}\), while the trivial upper bound is \(U_{p,e}^{\rm late}<p\); these imply the stated dimension bounds. Taking \(S=\varnothing\) gives full dimension for the no-contact set. For \(e\ge3\), the probability of a late exact contact is at most \(p^{1-e}\) at \(p\), summable over the primes, giving the Haar comparison.

For the no-contact set one can also read off an exact gauge at the natural cylinder scales: let \(g(B_k^{-1})=A_k^{-1}\) and extend monotonically between those values. The \(g\)-Hausdorff measure of the digit product is 1, by the same cylinder cover and uniform mass argument. The probability comparison for square contacts is the [separate exact Haar dichotomy](factorial-prime-power-images-and-profinite-contacts.md#an-exact-metric-dichotomy), not an implication of full dimension.
