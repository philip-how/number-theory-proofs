# Prime-weighted anomaly counting and a log-three-halves period threshold

1 January 2027. This improves the [long-grid period theorem](long-prime-seed-grid-near-square-root-log-period.md) with prime rather than integer anomaly counts. It also retains both source types at the larger cutoff. The [quantitative gcd theorem](quantitative-gcd-and-polylog-prime-seed-period.md) and elementary norm congruence are unchanged inputs; the new conclusion is a true source-incidence statement. It does not settle fixed-shift squarefree infinitude.

Let \(a\ge2, |c|>1\) be multiplicatively independent coprime integers with signed \(c\). Let \(L\to\infty\) and use ordinary-to-\(a\) auxiliary primes \(\ell\in[L,4L]\), prime seeds \(n\in(Y/2,Y]\), with \(Y>8L\) for large \(L\). Write \(F_\ell(n)=\Phi_{2\ell}(a^n,c)\). For a fixed \(\epsilon>0\) choose
\[
 Y=\lfloor\exp((\log L)^2)\rfloor,\quad
 T=\left\lfloor\frac{(\log L)^{3/2}}{(\log\log L)^{1/2+\epsilon}}\right\rfloor,\quad
 \tau=\frac{(\log\log L)^{1/2+\epsilon/2}}{\sqrt{\log L}}.
\]
The proof also gives a polynomial-height regime: for any fixed \(\delta>0\), choose \(Y=\lfloor L^{1+\delta}\rfloor\), \(T=\lfloor\kappa\log L\rfloor\) with a sufficiently small fixed \(\kappa>0\) (depending on \(\delta\)), and the same \(\tau\).

For every retained ordinary auxiliary, all but \(o(Y/\log Y)\) prime seeds in this interval admit a genuine low-residue source with nonzero summand in the elementary norm identity and period
\[
    e=\operatorname{ord}_q(a)/\ell^b>T,\qquad
    b=v_\ell(\operatorname{ord}_q(a))\in\{0,1\}.
\]
Here \(q\ne\ell\) is an actual divisor of \(F_\ell(n)\) with \(v_\ell(q-1)=1\). There are only \(L^{o(1)}\) discarded auxiliaries, uniformly. In the first regime \(T\) can thus grow nearly as \((\log L)^{3/2}/\sqrt{\log\log L}\); in the polynomial-height regime it can grow as a fixed positive multiple of \(\log L\).

## 1. Retained gcd bounds for BOTH low-residue source types

The companion quantitative gcd theorem gives
\[
 \#\{N:\log\gcd(a^N-1,|c|^{2N}-1)\ge\tau N\}
 \le \exp(O_{a,c}(\tau^{-2}\log(2/\tau)))=L^{o(1)}.
\]
Discard each auxiliary having one such exceptional \(N=\ell e\), \(1\le e\le T\). Since \(T<L\), each exceptional integer can contain at most one prime factor in \([L,4L]\). All remaining auxiliaries have the gcd estimate simultaneously for these \(e\).

For either type of true low-residue source \(q\), the ratio \(z=-a^n/c\) has exact order \(\ell\) and \(\operatorname{ord}_q(a)=\ell^be\mid\ell e\). Thus
\[
    a^{\ell e}\equiv1,\quad c^{\ell e}=(-a^nz^{-1})^{\ell e}\equiv(-1)^{\ell e}\pmod q,
\]
giving \(q\mid\gcd(a^{\ell e}-1,|c|^{2\ell e}-1)\). Unlike the smaller-cutoff argument, the \(b=0\) type need not be absent; it obeys exactly this same gcd inventory. If \(B_{\ell,e}\) counts every distinct source of either exact normalized period \(e\le T\), then
\[
    B_{\ell,e}\le \frac{\tau\ell e}{\log(\ell+1)}.
\]
All these sources satisfy \(q>\ell>T\), so they are prime to \(e\). The total inventory \(B=\sum_{e\le T}B_{\ell,e}=O_{a,c}(L(\log L)^3)\); this deliberately loose bound is sufficient in both regimes.

## 2. Exact anomaly classes and their prime weights

The earlier elementary norm theorem shows that every such source has one compatible phase modulo \(e\), with at most one hole subprogression modulo \(\ell e\) in the \(b=1\) case, and no holes in the \(b=0\) case. On an active \(e\)-class \(n=r+ej\) the norm valuation is the valuation of \(a^{\ell n}+c^\ell\) because the denominator \(a^n+c\) is a unit. Differences of these numerators at distinct \(j,j'\) have exact depth
\[
 v_q(a^{\ell e}-1)+v_q(j-j')
\]
by LTE, valid for both \(b\). Consequently the valuation is constant on active indices except at most one exceptional \(j\)-class modulo \(q\): if some valuation is below the native depth all agree, and otherwise excess over that depth requires one \(q\)-class. (If no active indices occur, the contribution is identically zero.) It follows that the weighted low-period sum equals a fixed periodic baseline modulo
\(H=\operatorname{lcm}(1,\ldots,T)\), apart from at most one hole class mod \(\ell e\) and one depth-anomaly class mod \(qe\) per source.

These exception classes are now counted ONLY at prime seeds. In the superpolynomial-height regime set \(Z=\sqrt Y\); in the polynomial-height regime choose \(Z=Y^{1-\gamma}\) with a fixed \(0<\gamma<\delta/(1+\delta)\). In both cases \(\log(Y/Z)\asymp\log Y\), \(\ell e\le Z\) for large \(L\), and \(B(1+Y/Z)=o(Y/\log Y)\). The last estimate in the polynomial case follows from \(L Y^\gamma/Y=L^{-\delta+(1+\delta)\gamma}\to0\) faster than every polylogarithm.

For a modulus \(m=\ell e\) or \(qe\) at most \(Z\), a reduced class has \(O(Y/(\varphi(m)\log Y))\) prime hits by Brun–Titchmarsh. A nonreduced class contains at most one prime, which can be charged separately to \(2B\). In either case \(\varphi(m)\ge(\ell-1)\varphi(e)\), as \(q>\ell>T\ge e\). For \(m>Z\) use the integer-spacing bound \(1+Y/Z\). Summing the prime exceptions gives
\[
 \begin{aligned}
 \#\text{exceptional prime seeds}
 &\ll B(1+Y/Z)+\frac{Y}{\log Y}\sum_{e\le T}\frac{B_{\ell,e}}{(\ell-1)\varphi(e)}\\
 &\ll o(Y/\log Y)+\frac{Y}{\log Y}\frac{\tau}{\log L}\sum_{e\le T}\frac e{\varphi(e)}\\
 &\ll o(Y/\log Y)+\frac{Y}{\log Y}\frac{\tau T}{\log L}
   =o(Y/\log Y).
 \end{aligned}
\]
The mean totient ratio used here is elementary: \(e/\varphi(e)=\sum_{d\mid e}\mu^2(d)/\varphi(d)\), and its sum to \(T\) is at most \(T\prod_p(1+1/(p(p-1)))=O(T)\). In the superpolynomial-height regime \(\tau T/\log L=O((\log\log L)^{-\epsilon/2})\); in the polynomial-height regime it is \(O(\tau)\). No guessed distribution of prime positions or actual valuations is used.

## 3. Constant target matching, now on a potentially very large modulus

The periodic baseline is constant on each progression modulo \(H\). For the superpolynomial regime \(H\le T^T=\exp(o((\log L)^2))=Y^{o(1)}\). For the polynomial regime the elementary Chebyshev bound \(\log H=\psi(T)\le C T\) for an absolute constant \(C\) gives \(H\le L^{C\kappa}\); choose \(\kappa<(1/2+\delta)/(2C)\). In both regimes \(H\sqrt L=o(Y/\log Y)\). Moreover \(\ell\nmid H\), because \(T<\ell\); we do NOT need \(H<\ell\).

Split each progression in the entire prefix into blocks of at most \(\ell\) progression indices. There are at most \(H+Y/\ell\) such blocks. The ordinary auxiliary has nonzero slope \(\beta_\ell(a)H\bmod\ell\), irrespective of the actual size of \(H\). As in the original elementary norm proof, the regular constant-matching equation is \((Ak+D)G^k=M\), \(A\ne0\); for nonzero \(M\) each nonzero index difference \(h\) in a block determines at most one ordered pair, because \((G^h-1)(Ak+D)=-AhG^h\). For zero \(M\) there is at most one match. The singular affine equation has at most one match too. Therefore all integer matching positions number at most
\[
     (H+Y/\ell)(2+\sqrt{2\ell})=o(Y/\log Y)
\]
using \(\log Y=o(\sqrt L)\) in both regimes. Combining this with the prime-weighted anomaly count proves the assertion: otherwise only the small-period contributions could match the target, since all higher residue-depth primes have zero weight. This proof is uniform in the retained auxiliaries.

## 4. Source capacity and direct reciprocal status of reused colors

For a single actual prime \(q\) occurring at \(m\ge2\) distinct auxiliary colors, let \(g=-a\bmod q\) (all seeds are odd). At two different colors \(\ell_i,\ell_j\), the ratio \(g^{n_i-n_j}\) has exact order \(\ell_i\ell_j\), and the two seeds differ. Every other occurring color \(\ell_k\) divides \(\operatorname{ord}_q(g)\) by comparison with one of these colors. It follows that each of these other \(\ell_k\) divides \(n_i-n_j\). Hence \(L^{m-2}\le Y\), so \(m\le 2+\log Y/\log L\). Also same-color distinct seed differences must be divisible by the product of all other \(m-1\) colors. Accordingly such a source supplies at most
\[
     m(1+Y/L^{m-1})=O(1+\log Y/\log L+Y/L)
\]
incidences, since \(m/L^{m-2}\le O(1)\) uniformly for \(m\ge2,L\ge2\). The last bound is \(o(Y\log\log(3T)/(T\log Y))\) in both regimes.

A monochromatic source with \(e>T\) has its seeds in one class modulo \(e\). For a unit class with \(e\le\sqrt Y\) Brun–Titchmarsh yields \(O(Y/(\varphi(e)\log Y))\), and a nonunit class has at most one prime. For \(e>\sqrt Y\) use \(O(\sqrt Y)\) by spacing. The usual bound \(\varphi(e)\gg e/\log\log(3e)\), obtained by Mertens and splitting prime factors at \(\log e\), gives the maximum incidence count \(O(Y\log\log(3T)/(T\log Y))\) across all source types and colors. With ordinary auxiliary supply \(\gg L/\log L\) (as in the named verified Ogarko theorem for \(a=2\)), the total retained incidences are \(\gg (L/\log L)(Y/\log Y)\). Thus the true source union has cardinality
\[
    \gg \frac{L}{\log L}\frac T{\log\log(3T)},
\]
at logarithmic height \(O_{a,c}(YL)\).

There is a further exact fixed-shift reciprocity consequence of any multi-color reuse of these low-residue sources. The established minimal derived-color classification gives \(P_q=1\) when the order of \(a\) is divisible by the auxiliary; this holds at both colored occurrences by their exact ratio order. At a low-residue occurrence \((n_i,\ell_i)\), the intrinsic reciprocal quotient order \(Q_q\) belongs to \(\{1,n_i,\ell_i,n_i\ell_i\}\). At a second low-residue occurrence \((n_j,\ell_j)\), it belongs to the analogous set. The labels are all distinct primes (the seed and auxiliary intervals are disjoint, the two seeds differ by exact ratio order, and the auxiliaries differ). Hence the two sets intersect only at 1. Thus \(P_q=Q_q=1\) and \(q\) is a genuine tame contact of BOTH fixed shifts \(a^n+c,\ c^u+a\), not a varying derived shift. If the native depths of the two bases are unequal, the lower-native-depth base's contact lifts to every depth; at equality both do. This follows by cyclicity and the standard formula for the order modulo \(q^h\). Signed negative \(c\) is allowed as a unit base here, and its even-power native depth equals that of \(|c|\).

Consequently every multi-color source among the retained low-residue incidences is actually in the union of the two FIXED unbounded-contact banks. In particular, if both banks are assumed finite, then all but a fixed finite set of sources in these grids are monochromatic (in fact the finite set cannot occur at all for large \(L\), because \(q>\ell\)). This is a reuse restriction, not a contradiction: a large set of monochromatic sources need not supply fixed-shift unbounded contacts, and the source-union lower bound does not assert that multi-color reuse occurs.