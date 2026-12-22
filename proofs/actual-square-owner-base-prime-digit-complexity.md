# Nonzero base digits in actual shifted-factorial square cofactors

AI-assisted proof note, 22 December 2026. The first theorem is unconditional and counts the actual base-\(p\) digits, not a modeled residue or a factoradic expansion. It excludes sparse cofactor profiles, not arbitrary square factors.

Let \(c\ne0\) be a fixed signed integer, let \(N_n=n!+c>0\), and write \(Q_{n,p}=N_n/p^2\) when \(p>n\) is an actual prime-square divisor. The number of nonzero base-\(p\) digits of \(Q_{n,p}\) equals that of \(N_n\).

**Theorem 1 (unconditional).** Fix \(A>1\) and \(\eta>0\). On density-one rows \(n\), every actual square owner \(n<p\le n^A\) satisfies
\[
         \#\{\text{nonzero base-}p\text{ digits of }Q_{n,p}\}
                   \ge (1/3-\eta)\frac{\log n}{\log\log n}.          \tag{1}
\]
The conclusion is uniform over the entire polynomial prime-height interval, regardless of the other prime factors of \(Q_{n,p}\).

## 1. A Matveev spacing bound for deep leading-prefix gaps

Use \([X,2X]\), with \(X\) large. For any actual owner in this dyad, list nonzero digit exponents in decreasing order \(e_1>\cdots>e_s\ge2\), positive digits \(a_j<p\). Set
\[
 P_j=\sum_{i\le j}a_i p^{e_i}=A_jp^{e_j},\quad
 W_j=\max(\log X,\log A_j),\quad
 G_j=\log(n!)-\log|n!-P_j|.
\]
The residual is nonzero because \(p>n\), \(p\mid P_j\), and \(p\nmid n!\). Also \(G_j\le\log(n!)\), by integrality. The final prefix is \(P_s=N_n\), so \(G_s=\log(n!)-\log|c|\).

For \(W_0\ge\log X\), consider rows having some qualifying prime and prefix with \(W_j\in[W_0,2W_0)\), and \(G_j/W_j\ge t\), for \(t\ge(\log X)^{3+\epsilon}\), any fixed \(\epsilon>0\). The number of such rows is
\[
                    O_{A,c}\left(\frac{X\log^3 X}{t}\right).       \tag{2}
\]
If the condition is nonempty, \(tW_0\ll X\log X\). Partition the row dyad into windows of length
\[
         H=\left\lfloor c_0\,tW_0/(\log X)^4\right\rfloor,
\]
for a sufficiently small fixed \(c_0>0\). Here \(H\gg(\log X)^\epsilon\) for large \(X\) and \(H\ll X/\log^3 X\). Choose one witness per qualifying row. For two rows \(n<m\) in such a window, use their respective approximations
\[
     \log(n!) -\log A_n-e_n\log p_n=O(e^{-tW_0}),\qquad
     \log(m!) -\log A_m-e_m\log p_m=O(e^{-tW_0}),
\]
where \(A_i\) is the chosen leading-prefix integer and \(e_i\) its lowest digit exponent. Subtraction, with \(B=m!/n!\), gives
\[
          \Lambda=e_m\log p_m-e_n\log p_n+
                         \log(A_m/(BA_n))=O(e^{-tW_0}).
\]
If nonzero, [Matveev's lower bound for linear forms in logarithms](https://doi.org/10.1070/IM2000v064n06ABEH000314) for at most three positive rational arguments yields
\[
                   \log|\Lambda|\ge-C_A(W_0+H\log X)\log^3 X.
\]
Here both prime logarithmic heights are \(O_A(\log X)\), the third argument has rational height \(O(W_0+H\log X)\), and both integer exponent coefficients are \(O(X)\) (because \(\log p\ge\log X\)). Arguments equal to 1 can be removed. With the specified \(H\), and since \(t\ge(\log X)^{3+\epsilon}\), this lower bound contradicts the approximations for large \(X\). Hence \(A_m p_m^{e_m}= B A_n p_n^{e_n}\).

If the primes differ, take the \(p_n\)-adic valuation: the left side has valuation at most \(2W_0/\log X\); the right side at least \(e_n\). But
\[
               e_n\log p_n=\log(n!)-\log A_n+O(e^{-tW_0})
                        \gg X\log X
\]
since \(W_0\ll X\log X/t\), impossible. Therefore the primes coincide, and this common prime exceeds \(m\), so is coprime to \(B\). Stripping its powers from \(A_m,A_n\) gives \(B=A_m'/A_n'\le e^{2W_0}\). In particular \(m-n\le2W_0/\log X\). Every window has at most \(O(W_0/\log X)\) qualifying rows. Multiplying by \(O(X/H)\), with the floor in \(H\) harmless, proves (2).

## 2. Charge exceptional gaps rather than discarding them all

For \(j<s\) the remaining tail \(R_j=N_n-P_j\) satisfies \(p^{e_{j+1}}\le R_j<p^{e_{j+1}+1}\); since \(e_{j+1}\ge2\), this is much larger than fixed \(|c|\). Hence
\[
                G_j=\log(n!)-e_{j+1}\log p+O_A(\log X).
\]
Also \(P_{j+1}\ge a_1p^{e_1}\ge N_n/p\), so
\[
               \log A_{j+1}=\log P_{j+1}-e_{j+1}\log p
                            =G_j+O_A(\log X).                  \tag{3}
\]
Set \(W_{s+1}=\log(n!)\); then (3) also holds for this last transition with \(G_s\) as above. The heights \(W_j\) are nondecreasing up to harmless \(O_c(1)\) at the final transition (they can, if desired, be capped at \(\log(n!)\); this does not affect the estimates). More explicitly \(A_{j+1}=A_j p^{e_j-e_{j+1}}+a_{j+1}\) for \(j<s\). Put \(R_j^*=\max(1,G_j/W_j)\) and \(t_0=(\log X)^{3+\epsilon}\). We select for each row with any square owner \(n<p\le n^A\) one whose number of nonzero digits is minimal. Rows with no such owner need no assertion. This selection is purely for counting, not a distribution assumption.

For \(t\ge t_0\), any prefix with \(R_j^*\ge t\) exits its dyadic \(W\)-bin after the transition in (3), for all sufficiently large \(X\) (since \(W_j\ge\log X\) and \(t\to\infty\)). Thus at most one such prefix per selected row can occur in any one bin. There are \(O(\log X)\) bins. From (2) the total number of prefix events \(R_j^*\ge t\) across the selected rows is
\[
                           O(X\log^4 X/t).
\]
Consequently, integrating the tail,
\[
 \sum_{n,j}\log^+(R_j^*/t_0)
             =\int_{t_0}^\infty\frac{\#\{(n,j):R_j^*>t\}}{t}\,dt
             \ll X(\log X)^{1-\epsilon}.
\]
By Markov, on all but \(o(X)\) rows the sum over its selected prefixes is \(o(\log X)\). On each of these rows (3) and \(W_j\ge\log X\) give
\[
 \log\frac{W_{j+1}}{W_j}
      \le O_A(1)+(3+\epsilon)\log\log X+
                        \log^+(R_j^*/t_0).
\]
Telescope all \(s\) transitions. Since \(W_1=O_A(\log X)\) and \(W_{s+1}=\log(n!)\asymp X\log X\), the left side totals \(\log X+O_A(1)\). Thus
\[
                    s\ge(1/(3+\epsilon)-o(1))\log X/\log\log X.
\]
The selected prime had the fewest digits, so the bound holds for all possible primes on each remaining row. Choose \(\epsilon\) according to \(\eta\) and sum dyadically to prove (1).

This argument does not need the square owner apart from ensuring the lower tail is large compared to fixed \(c\). It also applies to ordinary exterior prime divisors with all nonzero exponents at least one.

## 3. All-height gap bound from the explicitly checked rational abc theorem

For \(F\to\infty\), fixed signed \(c\ne0\), and \(S=F+c>0\), take any actual prime \(p^2\mid S\) with \(p\nmid F\). In increasing base-\(p\) digit order, write \(S=\sum_{i=1}^s a_i p^{e_i}\), \(2\le e_1<\cdots< e_s\). Put \(L=\log F\) and
\[
       D_F=\log\operatorname{rad}(F)+(12\log2+o(1))\,L/\log\log L.
\]
The checked rational abc statement with explicit constant [Sernau, independently kernel-verified by Sutherland](https://math.mit.edu/~drew/abc-lean/) lines 114–120, has logarithmic additive constant \(2^{2^{12j+89}}\) for exponent \(1+1/(j+1)\). Choose \(j=\lfloor(\log_2\log_2 L-90)/12\rfloor\), so this additive constant is at most \(\sqrt L\), and \(1/(j+2)=(12\log2+o(1))/\log\log L\).

Direct rational abc for \(F+c=S\) gives \((e_1-1)\log p\le D_F+O_c(1)\), because \(p^{e_1}\mid S\), and the gcd of \(F,c\) is bounded. For a proper bottom prefix \(A=\sum_{r\le i}a_r p^{e_r}\) put \(B=S-A\), \(U=A-c\ne0\) (since \(p\nmid c\)). Then \(F=U+B\) and \(g=\gcd(F,U)\) is a \(p\)-unit. The logarithmic radical of the primitive signed triple is bounded by
\[
 \log\operatorname{rad}(F)+\log |U|+\log B-2\log g
                             -(e_{i+1}-1)\log p .
\]
Applying the same abc inequality to this normalized triple and noting that the resulting coefficient of \(\log g\) is negative, while \(\log B\le L+O_c(1)\), gives
\[
                  (e_{i+1}-e_i-2)\log p\le D_F+O_c(1),
\]
using \(|U|\le O_c(p^{e_i+1})\). Thus \((e_s+1)\log p\le s(D_F+2\log p+O_c(1))\), and \(\log p\le D_F+O_c(1)\) from the initial bound.

For \(F=n!\) or a fixed-base power \(F=b^n\), \(\log\operatorname{rad}(F)=o(L/\log\log L)\). It follows that for every such actual square owner, **at every height**, the count of nonzero digits in \(S\) and \(S/p^2\) is at least
\[
                (1/(36\log2)-o(1))\log\log n.
\]
When \(\log p=o(L/\log\log L)\) the coefficient improves to \(1/(12\log2)\), in particular at polynomial prime heights. These are pointwise checked-abc bounds; the stronger polynomial-height result (1) instead has a density-one qualification and needs no abc.

No generic single exterior prime square has been excluded by these digit statements; they constrain actual cofactors which could otherwise be arbitrary.


### Fixed-base powers: the same unconditional coefficient

The density-one result (1) also holds for \(F=b^n\), fixed \(b\ge2\), \(S=b^n+c\), and **all** actual \(p^2\mid S\) with \(p\nmid b,\ p\le n^A\) (including fixed \(p\)). Use the same leading-prefix notation with \(G_j=\log F-\log|F-P_j|\). The residual is nonzero because each prefix is a multiple of \(p\) and \(p\nmid F\). For an internal prefix, the difference between \(\log|F-P_j|=\log|R_j-c|\) and \(\log R_j\) is \(O_c(1)\), even if \(R_j\) is bounded, by the nonzero integer residual. Thus (3) holds unchanged with \(W_{s+1}=\log F\).

For the spacing bound, \(B=b^{m-n}\) now has logarithmic height \(O_b(H)\). Use windows of length \(\lfloor c_0 tW_0/(\log X)^3\rfloor\), which is \(O(X/\log^3 X)\) because \(tW_0\le\log F=O(X)\). Matveev gives the lower bound \(-C_{A,b}(W_0+H)\log^3X\) for a nonzero comparison form, forcing equality as before. Distinct primes again contradict \(e_n\log p_n\asymp X\gg W_0\) by comparing valuations at \(p_n\), now without requiring \(p_n>n\). When the prime is the same, it is coprime to \(b\), and the exact equality after stripping its powers gives \(b^{m-n}\le\exp(2W_0)\). Thus \(m-n=O_b(W_0)\), not necessarily \(O(W_0/\log X)\). The larger window length exactly compensates for this difference: the total count per bin is still \(O_{A,b,c}(X\log^3X/t)\). The integrated excess jumps and telescoping argument therefore give (1) for the fixed-base power family as well. The case \(p\mid b\) is deliberately excluded.


### Growing prime-height caps

The same argument gives a continuum of unconditional density-one digit bounds. In a dyad \(X<n\le2X\), let \(W_*\ge\log X\) bound \(\log p\), and suppose \(W_*\le\min_{X<n\le2X}\log F_n\), with \(F_n=n!\) or \(F_n=b^n\) as applicable. Replace the prefix floor \(\log X\) by \(W_*\), retaining the conditions \(p>n\) in the factorial case or \(p\nmid b\) in the fixed-base case. The two prime heights in Matveev are now \(O(W_*)\), the integer coefficients still at most \(O(X\log X)\), so the comparison loss is
\[
       O\big(W_*^2\log X\,(U+H\log X)\big)
\]
for a prefix-height bin \([U,2U)\) in the factorial case, and \(O(W_*^2\log X\,(U+H))\) for fixed-base powers. Take \(t_0=W_*^2(\log X)^{1+\epsilon}\). When \(G_j/W_j\ge t\ge t_0\), use windows of length comparable to \(tU/(W_*^2\log^2 X)\), or \(tU/(W_*^2\log X)\) respectively. They contain at most \(O(U/\log X)\), or \(O(U)\) qualifying rows respectively by the same exact-equality argument. When the event is possible \(tU\le\log F_n\), ensuring the chosen window is smaller than the dyad; the prefix floor and threshold ensure its length tends to infinity.

The event count per bin is thus \(O(XW_*^2\log X/t)\). After summing \(O(\log X)\) bins and integrating, the total excess over \(t_0\) is still \(O(X(\log X)^{1-\epsilon})\) and is \(o(\log X)\) per row on a density-one set. Telescoping now gives
\[
 \#\{\text{nonzero digits}\}\ \ge\
 \frac{\log(\log F_n/W_*)-o(\log X)}
      {2\log W_*+(1+\epsilon)\log\log X+O(1)}
\]
on those rows, with the statement vacuous if the numerator is negative. In particular for any fixed \(B\ge1\), over all allowed actual owners with \(p\le\exp((\log n)^B)\), the nonzero digit count is at least \((1/(2B+1)-\eta)\log n/\log\log n\) for any fixed \(\eta>0\), on density-one rows. A harmless constant enlargement of \(W_*\) absorbs the dyadic variation \(\log(2X)\). No additional prime distribution estimate or abc hypothesis enters.


### Stronger pointwise bound for a fixed-base power backbone

For \(F=b^n\) there is no need for row comparison at all. For every leading prefix \(P_j=A_jp^{e_j}\) of an actual \(p^2\mid b^n+c\), \(p\nmid b\), the three-logarithm expression
\[
                        n\log b-e_j\log p-\log A_j
\]
is nonzero by its rational equality test modulo \(p\). Matveev applied directly, with the fixed first logarithmic height, gives
\[
        G_j=\log F-\log|F-P_j|
                   \ll_{b,c}(1+\log p)(1+\log A_j)\log(2n).
\]
For a prefix not close to \(F\) the same bound is trivial. Set \(W_j=\max(1,\log p,\log A_j)\), \(W_{s+1}=\log F\); (3) with error \(O_c(1+\log p)\) is valid. It follows that every transition satisfies \(W_{j+1}\le C_{b,c} W_j(1+\log p)\log(2n)\), including the final residual \(-c\). Telescoping, with \(W_1=\max(1,\log p)\), yields the pointwise bound
\[
   s\ \ge\ \frac{\log(\log F/\max(1,\log p))}
                {\log\big(C_{b,c}(1+\log p)\log(2n)\big)} .
\]
In particular **every** actual \(p^2\mid b^n+c\), \(p\nmid b\), with \(p\le n^A\) has at least \((1/2-o(1))\log n/\log\log n\) nonzero base-\(p\) digits, uniformly; for \(p\le\exp((\log n)^B)\), \(B\ge1\) fixed, the coefficient is \(1/(B+1)\). This improves the preceding density-one result in the fixed-base case. It is entirely unconditional.


### Balanced signed digits and nonzero digits throughout the expansion

For odd \(p\) the unconditional theorems also hold for balanced signed base-\(p\) digits of \(Q_{n,p}\), with each digit in \([-(p-1)/2,(p-1)/2]\) and leading digit positive. Shift exponents by two to represent \(F+c\). All leading prefixes are positive, with integer coefficients \(A_j>0\). A nonempty signed tail whose leading exponent is \(e\) has absolute value between \(p^e/2\) and \(p^{e+1}\), because its remaining lower digits have total absolute value at most \((p^e-1)/2\). Thus (3) holds just as before for \(\log|F-P_j|\), also when the partial prefix slightly overshoots the full value. The comparison at a large-gap event uses \(|\log P_j-\log F|\ll e^{-G_j}\), regardless of the sign of the residual. The exact valuation comparison and the growth bound \(W_{j+1}\le C(W_j+G_j+\log p)\) are unchanged. The pointwise all-height abc gap proof similarly uses signed \(U,B\) and their absolute magnitudes. The nonzero-digit counts therefore also apply to these signed expansions, not just canonical carry conventions.

For a local-in-the-expansion density-one result, select on each row an owner (and digit convention) maximizing the total excess \(\sum_j\log^+(R_j^*/t_0)\), instead of minimizing the number of digits. The same bin count applies to this selection, so that the excess is \(o(\log X)\) uniformly for every allowed choice on the retained rows. In particular at polynomial owner heights, any part of the leading-prefix growth from logarithmic height \(X^\alpha\) to \(X^\beta\), \(0\le\alpha<\beta\le1\) fixed (with the initial floor understood), requires at least
\[
                 \left(\frac{\beta-\alpha}{3+\epsilon}-o(1)\right)
                              \frac{\log X}{\log\log X}
\]
nonzero-digit transitions. This follows by telescoping just that part of the sequence and using the global excess bound to bound its excess. The pointwise fixed-base version similarly has \(2+\epsilon\) in place of \(3+\epsilon\) for polynomial owner heights, using its direct transition bound. This excludes allowing all the nonzero digits in one thin part of the logarithmic growth.


## 4. Weighted multiplicative generator complexity

A different unconditional consequence of the same logarithmic-form comparison concerns sparse multiplicative representations. Let \(h(u)=\log\max(a,b)\) for a positive rational \(u=a/b\) in lowest terms. Fix any polynomial bound on the absolute integer exponents in representations \(N_n=\prod_{i=1}^r u_i^{b_i}\). For a sufficiently large absolute constant \(C_*\), define
\[
                       \mathcal M=\prod_{i=1}^r C_*(1+h(u_i)).
\]
For fixed \(\alpha<1/2\), the number of factorial rows in \([X,2X]\) with such an actual representation and \(\mathcal M\le n^\alpha\) is \(O(X^{2\alpha+\epsilon})\) for any fixed \(\epsilon>0\). For fixed-base \(N_n=b^n+c\), pointwise \(\mathcal M>n^{1-\epsilon}\) for sufficiently large \(n\).

Indeed for two qualifying factorial rows \(n<m\), \(H=m-n\), put \(B=m!/n!\). The two lists of rational logarithms and \(\log B\) represent
\(\Lambda=\log(N_m/(B N_n))\), which is nonzero because equality of the integers would force \(c=Bc\). Its absolute size is \(O_c(1/n!)\). The explicit Matveev bound with variable number of positive rational logarithms has the factor \(30^{r+O(1)}(r+O(1))^{O(1)}\) times the product of their adjusted heights and \(\log\) of the coefficient bound. Increasing \(C_*\) absorbs these exponential and polynomial factors for each list. Terms equal to 1 can be removed, or repeated arguments merged. The remaining argument \(B\) has height \(O(H\log X)\), and the exponent bound is polynomial. Thus
\[
                   \log|\Lambda|\ge-O(X^{2\alpha}(1+H\log X)\log X).
\]
Taking \(H\le X^{1-2\alpha-\epsilon}\) contradicts the actual size for large \(X\); such rows must be that far apart, proving the claimed count (if the claimed exponent exceeds one the count is trivial). For fixed-base rows use the representation of \(N_n\) versus the single logarithm \(n\log b\), with the same nonvanishing and actual error \(O(b^{-n})\), giving the pointwise result.

In particular, for every actual polynomial-height square owner, any such representation of \(Q_{n,p}\) on density-one factorial rows has complexity \(>n^{1/2-\epsilon}\), since adjoining the owner factor \(p^2\) costs only \(O(\log n)\). For fixed-base powers its complexity is \(>n^{1-\epsilon}\) pointwise, with uniform exponent bounds as above. Applying this to the prime factorization when the entire cofactor is polynomially smooth yields at least \((1/2-o(1))\log n/\log\log n\) distinct prime factors on density-one factorial rows, and at least \((1-o(1))\log n/\log\log n\) for fixed-base powers. This last conclusion needs the stated smoothness restriction; the weighted complexity statement itself does not restrict individual generator heights.

