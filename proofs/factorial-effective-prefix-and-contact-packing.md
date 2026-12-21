# Explicit shrinking shifts for full factorial prefixes, and growing-window square-contact packing

*AI-assisted proof note. The inputs are the explicit polynomial radical inequality in the Alpöge–Anonymous–Claude Lean development and, for the optional prime-shift count only, the Cureton–Thorner zero-free strip. The applications were checked in separate AI review passes, not independently human-reviewed. The key finite polynomial packing/counting, two-factor charge, and actual factorial transfer identities are now [Lean-checked](../formal/FactorialRadicalDeficit/BUILDING.md#effective-polynomial-radical-packing-and-shared-factorial-contact); the asymptotic parameter choices, sieve and clustering arguments remain conventional proofs. They concern moving shifts and shared prime powers, not the unresolved fixed-shift squarefree-infinitude question.*

Throughout, \(\log\) is natural logarithm; \(\ell_j\) denotes the \(j\)-fold iterated logarithm to base two, and \(T_j\) the inverse tower, \(T_0(x)=x,\ T_{j+1}(x)=2^{T_j(x)}\).

## 1. Full prefixes at an explicit subpower scale

Let \(M=N!\), \(L=\ell_4 M\), and (for sufficiently large \(N\))
\[
 A=\left\lfloor\sqrt{L/1350}\right\rfloor-20,\qquad
 X=\left\lceil M^{1/A}\right\rceil.
\]
Thus
\[
 \log X=(\sqrt{1350}+o(1))\,\frac{\log(N!)}{\sqrt{\ell_4(N!)}}.
 \tag{1}
\]
Take a fixed finite set \(U\subset\mathbb Z\), and let \(\mathcal T_N\) be any subcollection of the integers \(\pm j!+u\) with \(1\le j\le N,\ u\in U\), together with an optional subset of a fixed finite set of integers. Duplicated integers can be removed. Assume the local admissibility condition
\[
 b_p=\#\{-t\bmod p^2:t\in\mathcal T_N\}<p^2
 \quad\text{for every prime }p.
\]
Write \(\mathfrak S_N=\prod_p(1-b_p/p^2)\). Uniformly over these admissible menus,
\[
 \#\{c\in[X,2X)\cap\mathbb Z:\ c+t\ne0,\ |c+t|\text{ squarefree for every }t\in\mathcal T_N\}
 =(1+o(1))X\mathfrak S_N.
 \tag{2}
\]
In fact the additive error in (2) is \(O_B(XN^{-B})\) for every fixed \(B>0\), with constants depending on the fixed menu of offsets and \(B\). In particular this replaces the qualitative statement that every fixed positive exponent of \(N!\) is sufficient in the [earlier factorial-prefix proof](polynomial-radical-tail-and-powerfree-counts.md#a-smaller-moving-shift-for-a-squarefree-factorial-prefix) with an explicit exponent tending to zero.

Examples:

* For \(\mathcal T_N=\{0,1!,\ldots,N!\}\), \(\mathfrak S_N\gg(\log N)^{-2}\). There are many squarefree positive shifts with a fully squarefree unsigned factorial prefix.
* For \(\mathcal T_N=\{j!\pm1:1\le j\le N,\ j!\pm1>0\}\), \(\mathfrak S_N\gg(\log N)^{-4}\). Modulo \(4\) the occupied residues of \(t\) are \(1,2,3\), so \(c\equiv0\pmod4\) is allowed; modulo \(9\) the occupied residues are \(1,2,3,4,5,7,8\), so \(c\equiv0,3\pmod9\) is allowed. At \(p\ge5\), \(b_p\le4p<p^2\). Thus both signs of the positive factorial sequence have a common squarefree translate at scale (1). This supplies a quantitative property-Q prefix statement; the general property-Q problem was already treated by [van Doorn and Tao](https://arxiv.org/abs/2512.01087). Nor is it property P for this sequence.
* Along infinitely many such moving shifts,
\[
 N=(1/\sqrt{1350}+o(1))\,\frac{\log c\,\sqrt{\ell_4 c}}{\log\log c}.
\]
This is an explicitly growing multiple of the elementary \(\log c/\log\log c\) prefix scale. It does not hold for one fixed \(c\) as \(N\) tends to infinity.

### Explicit radical input

Use the following theorem of the public Lean development, pinned at [d4095ece07abc1a29b3b774a14932f72dc158b13](https://github.com/AndrewVSutherland/alpoge-anon-claude/tree/d4095ece07abc1a29b3b774a14932f72dc158b13): [the statement CastRingHomSeparableCondition_8 and constant arithmeticExplicitInequalities_5](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/d4095ece07abc1a29b3b774a14932f72dc158b13/projects/05-szpiro-fueter-polya-faltings-cosets/src/P/ExplicitAbcCorollaries/PowerFreeValueCounts/ArithmeticExplicitInequalities.lean), instantiated by [arithmeticVariants_18](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/d4095ece07abc1a29b3b774a14932f72dc158b13/projects/05-szpiro-fueter-polya-faltings-cosets/src/P/DiophantineApplications/PowerFreeValueDensities/IntegerAndPrimeArguments.lean). The coefficient bound is a bound on the absolute value of every coefficient, \(B\ge2\); it is not a bound just on the logarithmic height. Integer evaluation is the specialization \(b=1\) via [unfoldCorollaries](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/d4095ece07abc1a29b3b774a14932f72dc158b13/projects/05-szpiro-fueter-polya-faltings-cosets/src/P/ExplicitAbcCorollaries/SquarefreeValueDensities/UnfoldCorollaries.lean). The derived short-interval theorem using this polynomial radical input was independently checked by [Sutherland's further-theorem verification](https://math.mit.edu/~drew/alpoge-anon-claude/further/); see also its [exact tower constant](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/further/statements/SquarefreeShortIntervals.lean).

Specifically if \(F\in\mathbb Z[T]\) is separable over \(\mathbb Q\) of degree \(q\ge1\), \(B\ge\max(2,\|F\|_1)\), \(z\ge1\) is an integer, \(F(z)\ne0\), and \(t\ge0\) is an integer, then
\[
 z^{q-1-1/(t+1)}\le B^{E_q(t)}\operatorname{rad}|F(z)|,\qquad
 E_q(t)=3q\,T_3\bigl(4+200(q+7)^2(t+2)\bigr).
\]
Consequently, with \(\Delta(m)=\log|m|-\log\operatorname{rad}|m|\) for nonzero integers,
\[
 \Delta(F(z))\le
 \left(1+\frac1{t+1}\right)\log z+(E_q(t)+1)\log B.
 \tag{3}
\]
This explicit degree dependence permits the size of the polynomial to grow; no exceptional set or hidden lower bound on \(z\) is needed.

### A large-square tail by packing in a one-variable polynomial

Choose
\[
 r=\left\lceil\frac32 A+3\right\rceil,\quad E=E_r(1)
 =3rT_3(4+600(r+7)^2),\quad
 D=\left\lfloor\exp\left(\frac{\log X}{4r(E+1)}\right)\right\rfloor.
 \tag{4}
\]
The constants in \(A\) ensure \(4+600(r+7)^2\le L-\Omega(\sqrt L)\). Since \(\log M=(\log 2)T_3(L)\), it follows that \(E=(\log M)^{o(1)}\). Thus \(\log D=(\log M)^{1-o(1)}=N^{1-o(1)}\), \(D=X^{o(1)}\), and \(D\) exceeds every fixed power of \(N\).

A useful uniform variant allows a modulus \(W\) with \(1\le W\le D^{1/4}\); put
\[
 P_0=X\exp(-2\log W-\sqrt{\log X}).
\]
In any interval of positive integers of diameter at most \(D\) contained in \([1,4M]\), there cannot be \(r\) distinct integers \(m_i\) each divisible by the square of some prime larger than \(P_0\). Indeed, order them with \(m_1\) least and evaluate the monic separable polynomial
\[
 F(T)=\prod_{i=1}^r(T+m_i-m_1)
\]
at \(z=m_1\). Its coefficient norm is at most \((D+1)^r\), while the radical of a product divides the product of its radicals. Hence
\[
 \Delta(F(m_1))\ge\sum_i\Delta(m_i)>r\log P_0.
\]
This is valid even if several \(m_i\) use the same prime as witness. By construction,
\[
 \begin{split}
 r\log P_0
 &=r\log X-2r\log W-r\sqrt{\log X}\\
 &\ge\tfrac32\log M+3\log X-\frac{\log X}{8(E+1)}-o(\log X).
 \end{split}
\]
Here \(A\log X\ge\log M\), \(r=O(\sqrt L)\), and \(2r\log W\le r\log D/2\). In contrast, (3) with \(t=1\) bounds the deficit by
\[
 \tfrac32\log(4M)+(E+1)r\log(D+1)
 \le \tfrac32\log M+(\tfrac14+o(1))\log X.
\]
This contradiction proves the packing claim. The finite reduction from the explicit polynomial radical hypothesis, and the exact interval count obtained by putting the marked integers in diameter-`D` blocks, are kernel-checked in `marked_block_card_lt`, `marked_interval_card_le`, and `prefix_budget_interval_count` of the [Lean companion](../formal/FactorialRadicalDeficit/FactorialContactPacking.lean).

Partition a length-\(X\) interval in \([1,4M]\) into diameter-\(D\) blocks. The number of integers with such a square witness is \(O(r X/D)\), uniformly. The same bound applies to the candidates \(c\in[X,2X)\) for one offset \(t\in\mathcal T_N\) and \(p^2\mid c+t\ne0\), because splitting at zero reduces absolute values to at most two such intervals of length at most \(X\). The \(O(N)\) zero values can simply be discarded.

For comparison, set \(W=1\). At intermediate primes \(Y<p\le P_0\), direct interval counting gives at most
\[
 O(X/(Y\log Y)+P_0)
\]
bad candidates per row. Thus all \(O(N)\) offsets together lose at most
\[
 O\left(NX/(Y\log Y)+NP_0+NrX/D+N\right)
 \tag{5}
\]
to large primes and zeros. This is smaller than every prescribed inverse power of \(N\) times \(X\) by taking \(Y=N^K\) with any sufficiently large fixed \(K\).

### Completing the simultaneous sieve

For the general menu there is a fixed \(C\) with \(b_p\le C\min(N,p)\), enlarging \(C\) for the finitely many extra offsets. This follows from \(p^2\mid j!\) for \(j\ge2p\). For the finitely many small primes, admissibility gives each factor at least \(1/p^2\). At \(p>2C\) the local products are bounded below using \(1-C/p\); Mertens' theorem and the tail above \(N\) give \(\mathfrak S_N\gg_C(\log(2N))^{-C}\). Also \(S=\sum_{p\le Y}b_p/p^2=O_C(\log\log(3N))\).

Apply CRT and Bonferroni as in the [earlier prefix proof](squarefree-factorial-and-dyadic-prefixes-short-shifts.md#finite-prime-counts-without-a-full-product-modulus), using two consecutive truncations of order \(J\). A subset of forbidden prime-square tests contributes its product density times \(X\), with endpoint error bounded by the product of its \(b_p\)'s. The truncated main-term error is \(O(X S^J/J!)\), and the summed rounding error is at most \((1+\sum_{p\le Y}b_p)^{J+1}\). To get an arbitrary inverse polynomial error, one must use \(J=\lceil C_B\log N/\log\log(3N)\rceil\), not merely a constant times \(\log\log N\); Stirling then gives \(S^J/J!=O(N^{-B-2})\) with sufficiently large \(C_B\). The endpoint error is \(\exp(O_{B,K}((\log N)^2/\log\log N))=X^{o(1)}\), negligible. The tail of the Euler product is \(O(N/(Y\log Y))\). Combining with (5) proves (2) and the claimed error.

## 2. Prescribed mixed patterns, including prime shifts

For the unsigned list \(T_j=j!\), \(1\le j\le N\), choose any \(B_{\rm bad}\) specified bad rows and require every other row, as well as \(c\), to be squarefree. The earlier [CRT construction](squarefree-factorial-and-dyadic-prefixes-short-shifts.md#prescribed-factorial-patterns) supplies distinct witness primes \(p_j\) in \([K_0N^2\log N,2K_0N^2\log N]\) for a sufficiently large absolute \(K_0\). They can be chosen so no \(p_j^2\) divides \(k!-j!\) for a required good row \(k\). For each bad \(j\), the number of excluded primes is \(O(N^2)\), counting the prime divisors of the nonzero products of consecutive factors minus one for each \(k\); the interval contains \(\gg K_0N^2\) primes. Impose \(c\equiv-j!\pmod{p_j^2}\) and let \(W=\prod_jp_j^2=\exp(O(B_{\rm bad}\log N))\). Each prescribed class is a unit and is compatible with the good rows and the squarefreeness of \(c\) at the witness primes.

There is a constant \(c_0>0\) such that
\[
 B_{\rm bad}\le c_0\frac{\log D}{\log N}
 \tag{6}
\]
guarantees \(W\le D^{1/4}\). This allows \(N^{1-o(1)}\) prescribed bad rows, with the indicated explicit bound; it does not mean a fixed positive fraction of all rows. Let \(\mathfrak S_{\rm good,W}\) be the singular series for \(c\) and the good rows, omitting primes dividing \(W\). It is \(\gg(\log N)^{-2}\), since the local obstructions for the full unsigned list are absent and omitting tests only increases factors. The count in the prescribed progression is
\[
 (1+o(1))\frac XW\mathfrak S_{\rm good,W}.
 \tag{7}
\]
Indeed, use \(Y=N^K\) large enough to include all witnesses, and use the same Bonferroni sieve in the progression, omitting these primes. CRT gives main length \(X/W\) with the same rounding error. For \(Y<p\le P_0\) the number of failures in the progression is \(O(X/(Wp^2)+1)\) for each good row, while the packing bound for \(p>P_0\) ignores the progression. Thus the aggregate error is
\[
 O\left(NX/(WY\log Y)+NP_0+NrX/D\right).
\]
After division by \(X/W\), this is smaller than any fixed inverse polynomial in \(N\) on choosing \(K\) large enough, by \(W\le D^{1/4}\) and the definition of \(P_0\). The corresponding finite-prime error is also arbitrarily inverse polynomial relative to \(X/W\), by the preceding Bonferroni choice. This proves (7).

The same result holds for **prime shifts** \(c\) in the progression. Here use additionally the uniform Dirichlet zero-free strip supplied by [Cureton–Thorner](https://hexagonmath.org/2610.00200v2), with its [Lean development](https://github.com/AxiomMath/DedekindZetaZeroFree/tree/09afbb4ce6570c1615d58509dc197fc9f0956b7d), as in the previous [prime-shift analysis](squarefree-factorial-and-dyadic-prefixes-short-shifts.md#prime-shifts-for-factorial-prefixes). Write \(b_p^*\) for the number of forbidden unit classes modulo \(p^2\) among the good factorial offsets, and put \(\mathfrak S_{\rm good,W}^*=\prod_{p\nmid W}(1-b_p^*/\varphi(p^2))\gg(\log N)^{-1}\). Only \(j<p\) gives a unit class, so \(b_p^*\le p-1\) for \(p\le N\) and the usual large-\(p\) tail is summable. The count is
\[
 (1+o(1))\frac{\int_X^{2X}dt/\log t}{\varphi(W)}\mathfrak S_{\rm good,W}^* .
 \tag{8}
\]
To justify uniformity, smooth the interval, with transitions of relative size \(N^{-C_B}\) if inverse-polynomial precision is desired. The uniform strip gives the prime number theorem in each reduced residue class modulo \(q\) with a power-saving smoothed error \(O(X^\sigma N^{O_B(1)}\log^2(qX))\) for a fixed \(\sigma<1\) (using the weight divided by \(\log t\) for the exact integral main term). The moduli in Bonferroni are at most \(W Y^{O(J)}=X^{o(1)}\), and the summed number of classes is \(\exp(O_{B,K}((\log N)^2/\log\log N))=X^{o(1)}\). The errors and smoothing transitions are negligible relative to the progression main term, to any prescribed inverse power of \(N\). The integral is needed rather than \(X/\log X\) when using this precision. Count remaining failures by the *unweighted* bound used for (7); its relative cost against the prime main scale is at most an extra factor \(\log X\ll N\log N\), absorbed by increasing \(K,C_B\). This proves (8). In particular the unsigned all-good case \(W=1\) gives prime shifts at the explicit scale (1).

The same inverse-polynomial precision also gives exact first failure at row \(N\), subtracting the all-good counts for \(N-1\) and \(N\) in the **same** interval \([X,2X)\). The local product drop has the lower bound from the [first-failure analysis](squarefree-factorial-and-dyadic-prefixes-short-shifts.md#shorter-prime-intervals-and-the-exact-first-bad-factorial-row), \(\mathfrak S_{N-1}-\mathfrak S_N\gg N^{-2}(\log N)^{-4}\), and analogously for the starred products. Thus the differences of the corresponding main terms are asymptotic counts, including for prime shifts. For the signed positive menu the identical integer-count subtraction applies to adding one or both new endpoint shifts: primes in the same interval \([K_0N^2\log N,2K_0N^2\log N]\) that avoid the earlier-term differences provide a new local class: there are \(O(N)\) differences, each with logarithmic size \(O(N\log N)\), excluding only \(O(N^2)\) primes. The new signed terms differ by 2. This gives the same relative drop lower bound of order \(1/(N^2\log^2 N)\). No fixed shift with infinite prefix is inferred.

### A larger mixed-pattern range by homogeneous progression packing

The restriction \(W\le D^{1/4}\) in (6) is unnecessary if one applies the **homogeneous** form of the same explicit polynomial radical theorem. In fact the main scale (1) accommodates \(B_{\rm bad}\le c_1 N/\ell_4(N!)\) for a sufficiently small absolute \(c_1>0\). The integer and prime asymptotics (7)–(8), and their inverse-polynomial error statements, still hold.

Here is the extra argument. In a given prescribed progression assume \(W\le X^{1/A}\) and put
\[
 P_1=(X/W)\exp(-\sqrt{\log X}).
\]
For sufficiently large \(N\), \(P_1>W\). Suppose \(r\) marked positive values \(m_i\le4M\) in the progression lie within diameter \(WD\), ordered with \(m_1\) least. Each has a square-prime witness \(p_i>P_1\). Put
\[
 g=\gcd(m_1,W),\quad a=m_1/g,\quad b=W/g,\qquad
 d_i=(m_i-m_1)/W,\qquad F(T)=\prod_{i=1}^r(T+d_i).
\]
The \(d_i\) are distinct nonnegative integers at most \(D\). We have \(\gcd(a,b)=1\), and the homogeneous value \(V=b^rF(a/b)=\prod_i(m_i/g)>0\) is an integer. Each \(p_i^2\mid m_i/g\), because \(p_i>W\ge g\). Thus \(\Delta(V)>r\log P_1\). The upstream binary-form statement \(\mathrm{CastRingHomSeparableCondition\_8}\), with \(t=1\), says
\[
 \max(a,b)^{r-3/2}\le B^E\operatorname{rad}(bV),
 \qquad B=(D+1)^r.
\]
This is its actual homogeneous evaluation specialization, not an additional theorem assumption. Since \(V\le B\max(a,b)^r\), \(\max(a,b)\le4M\) and \(\operatorname{rad}(bV)\le b\operatorname{rad}V\), it follows that
\[
 \Delta(V)\le\tfrac32\log(4M)+(E+1)r\log(D+1)+\log W
 \le\tfrac32\log M+(\tfrac14+o(1))\log X.
\]
But \(r\log P_1=r(\log X-\log W-\sqrt{\log X})\) and \(r/A=3/2+o(1)\), giving the contradictory lower bound \(\tfrac32\log M+(3/2-o(1))\log X\). Hence there are at most \(r-1\) high-square candidates in any diameter-\(WD\) interval *in the progression*. As \(WD\ll X\), the large-square error per row is now \(O(rX/(WD))\), rather than the unweighted \(O(rX/D)\). At intermediate primes use CRT as before, with the upper rounding term \(P_1\). Its ratio to the progression scale \(X/W\) is \(\exp(-\sqrt{\log X})\); the large-square term has relative size \(O(r/D)\). The prime-shift argument again uses these integer error counts, absorbing an extra \(\log X\) by increasing \(Y\).

The witness construction has \(\log W=O(B_{\rm bad}\log N)\). The permitted \(\log W\le\log X/A\) now allows \(B_{\rm bad}\le c_0'\log X/(A\log N)\), of order \(N/\ell_4(N!)\) as claimed. This enlarges (6) by the rapidly growing polynomial-radical multiplier; the original unweighted packing remains the finite reduction formalized in Lean.

One can use an even larger witness modulus at a controlled cost in the shift scale. Fix \(0<\eta<1\) (or take \(\eta\to0\) with \(\eta\) bounded away from 1), and instead choose
\[
 A_\eta=\left\lfloor(1-\eta)\sqrt{L/1350}\right\rfloor-20,\quad
 X_\eta=\left\lceil M^{1/A_\eta}\right\rceil,\quad
 r_\eta=\left\lceil\frac{(3/2)A_\eta+3}{1-\eta}\right\rceil.
\]
Use \(E_{r_\eta}(1)\) and \(D_\eta\) defined as in (4), and allow \(W\le X_\eta^\eta\). For fixed \(\eta\) this gives the same tower margin \(4+600(r_\eta+7)^2\le L-\Omega(\sqrt L)\) and the same growth of \(D_\eta\). For \(\eta\ge1/2\) we no longer assume \(P_1>W\). Instead note that \(g\) can only have prime factors among the witness primes, all \(O(N^2\log N)\), whereas \(P_1=X_\eta^{1-\eta}\exp(-\sqrt{\log X_\eta})\) exceeds these; the high square divisors still survive division by \(g\). Thus the homogeneous packing remains valid. Now the lower deficit satisfies \(r_\eta\log P_1\ge(3/2)\log M+(3-o(1))\log X_\eta\), while the upper bound is \((3/2)\log M+(1/4+\eta+o(1))\log X_\eta\). All integer counting estimates go through since \(WD_\eta\ll X_\eta\). The prime asymptotic also continues when \(\eta<1/32\) is fixed with a positive margin: choose the strip line \(\sigma>31/32\) such that \(\sigma+\eta<1\), to absorb the prime-counting error relative to the progression main scale. Slowly vanishing \(\eta\) satisfies this requirement.

In this range \(B_{\rm bad}\le c_0'\eta\log X_\eta/\log N\) is allowed, i.e. order \(N/\sqrt{\ell_4(N!)}\) for fixed \(\eta>0\), with
\[
 \log X_\eta=\left(\frac{\sqrt{1350}}{1-\eta}+o(1)\right)
                 \frac{\log(N!)}{\sqrt{\ell_4(N!)}} .
\]
Taking any slowly vanishing \(\eta\) gives the original leading constant and order \(\eta N/\sqrt{\ell_4(N!)}\) prescribed failures. The quantitative claim is only for moving shifts.

There is also an explicit linear tradeoff. For any fixed \(\beta\ge0,\ \epsilon>0\), if \(B_{\rm bad}\le\beta N/\sqrt L\), one may take the integer-shift search scale
\[
 \log X_\eta=(\sqrt{1350}+4\beta+\epsilon+o(1))\,\frac{\log M}{\sqrt L}.
\]
Indeed the prescribed witness primes lie in the same interval \( [K_0N^2\log N,2K_0N^2\log N]\), so \(\log W=(4+o(1))B_{\rm bad}\log N\). Choose \(\eta=1-\sqrt{1350}/(\sqrt{1350}+4\beta+\epsilon)\); the strict slack ensures \(W\le X_\eta^\eta\). The prime-shift version follows with the additional strip margin just stated.



## 3. Shared square powers in much wider factorial windows

Fix a finite set \(C\subset\mathbb Z\setminus\{0\}\). As in the [earlier growing-window note](factorial-growing-window-shared-prime-packing.md), an occurrence at base \(n\) and window size \(H\) is
\[
 p^e\mid(n+i)!+c,\quad p^e\mid(n+j)!+b,\quad 0\le i<j\le H,\quad c,b\in C,\quad p>n.
\]
The transfer polynomial is \(c\prod_{i<u\le j}(T+u)-b\). For large \(n\) in the ranges below, it has exactly one distinct primitive irreducible factor whose value is divisible by \(p\), and that factor has polynomial multiplicity \(m\). This follows from the coefficient, root and discriminant bounds in the earlier note (the primes exceed all the fixed scalar factors and the relevant discriminants). Since the later row forces \(p>n+j\), cancellation in the factorials gives \(p^e\) dividing the transfer value. The marked primitive factor therefore has value divisible by \(p^{\lceil e/m\rceil}\).

All the conclusions of the earlier note, including the pointwise bound \(p\le n^{1+o(1)}\operatorname{rad}L(n)/L(n)\) with \(L(n)=\prod_{i=0}^H(n+i)\), hold now for
\[
 H=o(\sqrt{\ell_4 n}),\quad H\to\infty,
 \tag{9}
\]
in place of \(H\log(2H)=o((\ell_6 n)^{1/5})\). In particular, at most one distinct prime supplies a shared exponent \(e>m\), and \(e>2m\) never occurs. For a single fixed shift all transfers are separable; the prior triple-contact bound then implies that at most one pair shares a square, and no pair shares a cube. For polynomially indexed windows \(n=f(s)\) of fixed degree at least two, even such a single shared square (or more generally \(e>m\)) cannot occur.

Here is the improved radical estimate underlying these statements. Let \(F\) be the reduced product selected in the earlier proof, including only the one or two selected transfer factors and, when needed, the linear factors of \(L(n)\). Its degree \(q=O_C(H)\) and \(\log\max(2,\|F\|_1)=O_C(H\log(2H))\). In (3) choose \(t\to\infty\) sufficiently slowly that \(q^2(t+2)=o(\ell_4 n)\). Then \(E_q(t)=(\log n)^{o(1)}\), and (3) gives \(\Delta(F(n))\le(1+o(1))\log n\) uniformly. More precisely, for \(q^2=o(\ell_4 n)\) one may take
\[
 t=\left\lfloor\frac{\ell_4 n-\sqrt{\ell_4 n}-4}{200(q+7)^2}\right\rfloor-2
\]
and obtain
\[
 \Delta(F(n))\le\left(1+(200+o(1))\frac{(q+7)^2}{\ell_4 n}\right)\log n.
\]
Each actual excess power charges at least \((\lceil e/m\rceil-1)\log p\) against this budget. The deficit of \(L(n)\), when included, charges only other primes. For polynomial starts take the reduced product after substitution and apply the bound at \(s\); a repeated factor of the composition divides \(f'\), whose nonzero value is smaller than \(p>f(s)\) at large \(s\). Thus no relevant multiplicity is lost and the new budget \((1+o(1))\log s\) contradicts \(\log p\ge(\deg f+o(1))\log s\). These arguments are the same arithmetic as the preceding note, but with the stronger explicit polynomial radical theorem.

A weaker pointwise budget \((3/2+o(1))\log n<2\log n\) also allows \(H\le\kappa\sqrt{\ell_4 n}\) for fixed \(\kappa<1/(2\sqrt{600})\) when selecting two marked factors, giving the same at-most-one and no-exponent-\(>2m\) assertions in that range. The near-linear prime-height bound then weakens to \(n^{3/2+o(1)}\); for polynomial starts of fixed degree \(d\) choose \(\kappa<1/(d\sqrt{600})\) and select one factor of the transfer.

### Density-one exclusion and clustering at the larger scale

Let \(H\le\kappa\sqrt{\ell_4 Z}\) for fixed \(0<\kappa<1/(2\sqrt{600})\) and \(Z\to\infty\). Mark an integer base \(n\in[Z,2Z]\) if it has any such occurrence with \(e>m\). Then
\[
 \#\{\text{marked bases in }[Z,2Z]\}\ll_C H Z/D_1,\quad
 D_1=\left\lfloor \exp\left(\frac{\log Z}{16 C_1 H(E_{2H}(1)+1)}\right)\right\rfloor
 =\exp((\log Z)^{1-o(1)}),
 \tag{10}
\]
for an appropriate fixed \(C_1=C_1(C)>0\) (take \(H\ge1\)). This is a density-one exclusion with an explicit increasing window size. Furthermore the marked bases occur in clusters of diameter \(O_C(H)\), with distinct clusters separated by more than \(D_1\).

To prove it, suppose two marked bases \(n_1<n_2\) have difference \(d\le D_1\) but greater than \(2C_2(H+1)\), where \(C_2\) bounds the absolute values of the roots of the selected primitive transfer factors divided by \(H+1\). Select the marked primitive factor \(f_i\) for each base; they are separable. Their product \(F(T)=f_1(T)f_2(T+d)\) is separable because its two root disks are disjoint. Its degree is at most \(2H\) and \(\log\max(2,\|F\|_1)\le C_1 H\log(D_1+H+2)\) by the earlier coefficient bounds and translation. Both factor values at \(n_1\) are nonzero and carry a prime square with respective prime \(>n_i\); hence \(\Delta(F(n_1))\ge2\log Z\), even if the two primes coincide. But
\[
 \Delta(F(n_1))\le\tfrac32\log n_1+(E_{2H}(1)+1)C_1 H\log(D_1+H+2)
 \le(3/2+1/16+o(1))\log Z.
\]
The [Lean companion](../formal/FactorialRadicalDeficit/FactorialContactPacking.lean) verifies the underlying two-factor logarithmic charge and the actual shared-divisor transfer identity; the root-disk separation is the ordinary polynomial argument above. The strict bound on \(\kappa\) ensures \(4+600(2H+7)^2\le(1-\epsilon)\ell_4 Z\) for some \(\epsilon>0\), so \(E_{2H}(1)=(\log Z)^{o(1)}\) and \(D_1\gg H\). This proves the contradiction. Each interval of diameter \(D_1\) has its marked bases within distance \(2C_2(H+1)\), giving (10). To see the cluster statement, split the ordered marked bases when a consecutive gap exceeds \(2C_2(H+1)\); every such gap exceeds \(D_1\). Within any cluster a first diameter exceeding \(2C_2(H+1)\) would be at most \(4C_2(H+1)<D_1\), already impossible.

This excludes shared excessive powers in growing windows on almost every base. For fixed squarefree shifts the restriction \(p>n\) loses no square witnesses at sufficiently large bases. The argument does **not** constrain an isolated prime-square divisor of \(n!+c\).
