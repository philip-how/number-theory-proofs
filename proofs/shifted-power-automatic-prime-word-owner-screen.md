# Automatic owner exclusion for primes with low binary-word Hankel rank

AI-assisted partial result, 27 December 2026. Here the low-complexity condition is on the **actual prime owner's own binary digits**, not on the shifted-power cofactor. It automatically produces the short affine dyadic representation needed in the previously audited logarithmic-form/Padé depth theorem; that representation is not an extra hypothesis. The resulting row-count screens are unconditional, cover all prime heights, and include native common-Wieferich owners at the smaller complexity cap. Unrestricted high-complexity private owners remain uncontrolled.

Fix an odd integer \(c\), \(|c|>1\). Consider actual prime-square owners \(p\) of \(2^n+c\), with \(2^n+c\ne0\). Use \(L=\lfloor\log_2 p\rfloor+1\) for the bit length of \(p\), and \(a_0,\dots,a_{L-1}\in\{0,1\}\) for its canonical binary digits in decreasing significance; \(a_0=1\).

## 1. A short recurrence forced by an entire-word Hankel matrix

For an integer \(R\ge1\) satisfying
\[
                           R(R+3)/2\le L,                     \tag{1}
\]
form the leading rectangular Hankel matrix
\[
 {\cal H}_{p,R}=(a_{u+v})_{\ 0\le u<L-R,\ 0\le v\le R}.
\]
This matrix uses the entire word: its last possible digit index is \(L-1\). Suppose that
\[
                      \operatorname{rank}_{\mathbf Q}{\cal H}_{p,R}
                                      \le R .                \tag{2}
\]
Thus its \(R+1\) columns are dependent; no particular predictive recurrence is given.

Choose a nonzero rational relation on those columns, let \(t\le R\) denote its last nonzero coefficient index, and normalize that coefficient. The case \(t=0\) is impossible since the first digit is 1. The relation gives a homogeneous recurrence of order \(1\le t\le R\) valid for \(M=L-R\) consecutive positions. Extend the first \(t\) digits by this recurrence, writing the resulting sequence \(y_j\), \(j\ge0\). Forward induction proves that it matches the actual prime word through the first \(M+t=L-R+t\) digits. By (1) we have \(M\ge R(R+1)/2\ge t(t+1)/2\). The binary symmetric-power argument of [Exact finite Hankel-rank bounds](shifted-power-actual-cofactor-hankel-rank.md), §1 (apply Cayley–Hamilton to \(y_j^2-y_j\) in dimension \(t+t(t+1)/2\)), forces all of the extension digits to be 0 or 1. It is therefore eventually periodic.

Let \(Y=\sum_{j\ge0}y_j2^{-j-1}=U/W\) in lowest terms. The first digit is 1, so \(1/2\le Y\le1\), with \(U,W\ge1\). The transient-safe rational denominator argument of that same note, §2, gives
\[
                W\le3^t,\qquad W\mid 2^t Q(1/2),
\]
where \(Q\) is the reduced generating-function denominator of the extension, normalized at zero. It is a squarefree product of cyclotomic polynomials, \(\deg Q\le t\), and \(2^tQ(1/2)\) is a nonzero integer of absolute value at most \(3^t\). Matching the initial \(L-R+t\) binary digits, and bounding both remaining normalized tails between 0 and \(2^{-(L-R+t)}\), gives
\[
 U2^L=Wp+V,\qquad V\in\mathbb Z,\qquad
 |V|\le W2^{R-t}\le3^t2^{R-t}\le3^R.                          \tag{3}
\]
Also \(U\le W\le3^R\). This is an exact integer representation, even if the original recurrence failed at some of the final \(R-t\) digits; there is no assumption that the entire prime word obeys a prescribed recurrence.

All powers of 2 can be normalized to fit the actual affine owner theorem. Under (1), \(R=O(\sqrt L)\), so \(p\ge2^{L-1}>3^R\) for large \(L\). Thus \(V\ne0\), since \(V=0\) in (3) would imply \(p\mid U\), and \((U,V)=(U,W p)=1\). Put \(a=v_2(W)\), \(h=v_2(U)\); both are \(O(R)\) and \(L>a\). Since \(p\) is odd, (3) gives \(v_2(V)=a\), including when \(a=0\). Divide by \(2^a\) and absorb \(2^h\) into the exponent:
\[
 D2^k=wp+r,\qquad
 D=U/2^h,\ w=W/2^a,\ r=V/2^a,\ k=L-a+h.                       \tag{4}
\]
Here \(D,w\ge1\) odd, \(r\ne0\) odd, \((D,|r|)=1,\ k\ge1\), and
\[
           \max(D,w,|r|)\le3^R,\qquad |k-L|=O(R).              \tag{5}
\]
There is no ambiguity from a rational having two binary expansions: (3) uses the actual extended binary digit sequence, and its tail bound holds for either representation.

The exceptional case \(D=|r|=1\) cannot occur at unbounded actual support primes. It would give \(2^k\equiv\pm1\bmod p\), so \(\operatorname{ord}_p(2)\le2k=O(L)\). But the true contact gives \(-c\in\langle2\bmod p\rangle\), and the integer products \(2^u(-c)^v\) for \(0\le u,v\le \eta\log p\), sufficiently small fixed \(\eta>0\), are distinct by oddness and \(|c|>1\), with absolute values below \(p/3\). They therefore remain distinct modulo \(p\), forcing \(\operatorname{ord}_p(2)\gg_c(\log p)^2\), a contradiction.

## 2. All-height owner bound from the automatic representation

Suppose \(p^E\mid2^n+c\), \(E\ge2\), at a prime satisfying (1)–(2). In (4)–(5), \(\log(D|r|w)=O(R)=o(\log p)\) uniformly as \(L\to\infty\), because \(R=O(\sqrt L)\). The normalized conditions and nonunit exception of [Sharp actual prime-power depth at short affine dyadic representations](shifted-power-affine-dyadic-pade-depth.md) are now all verified. Applying its theorem (1) gives, uniformly including growing depths \(E\),
\[
 E(\log p)^2\le(1+o(1))n(\log D+\log|r|)\log2
                  \le(1+o(1))\,2nR\log3\log2.                 \tag{6}
\]
In particular there is an absolute-in-\(R,n,L\) constant depending only on the fixed shift such that \(L\ll_c\sqrt{n R}\) for square owners. Because \(R\le\sqrt{2L}\), even without imposing any further cap on \(R\) this proves
\[
                  L\ll_c n^{2/3}                            \tag{7}
\]
for the full square-root-scale Hankel deficiency screen. Thus a genuinely super-\(n^{2/3}\) logarithmic-height prime owner cannot have a binary word satisfying (1)–(2), without supposing a short affine representation in advance.

The count below uses (6) at \(E=2\); it does not assume (7) for arbitrary primes which do not pass the digit test.

## 3. Counting the possible low-recurrence prime words, and a much smaller multiplier bank

We now count all digit strings satisfying (1)–(2), not just those producing prime values. The recurrence extension above has rational generating function \(G=P/Q\) with \(\deg P<t\), \(\deg Q\le t,\ Q(0)=1\) and \(Q\) a squarefree cyclotomic product. Consequently the integral polynomial \(x^t Q(1/x)\) is a monic annihilator of degree \(t\) for the sequence: multiplying the power series by \(Q\) gives zero coefficients at indices at least \(t\). Its factors are a power of \(x\) (possibly absent) and distinct cyclotomic factors. A fixed degree-\(t\) annihilator together with the first \(t\) binary digits determines the whole extension, regardless of nonminimality of the original recurrence. We may count these special integral annihilators instead of all rational recurrences.

The number of choices of a squarefree set of cyclotomic factors of total degree at most \(t\) is
\[
                      \exp(O(t^{2/3}\log(2+t))).              \tag{8}
\]
Indeed the elementary bound \(\varphi(k)\ge\sqrt{k/2}\) follows by multiplying the factors in \(\varphi(k)^2/k\) (all odd-prime factors are at least 1, and the factor at 2 is at least \(1/2\)). Thus each index is at most \(2t^2\). For \(s\) distinct indices in increasing order, their sum of totients is \(\gg\sum_{j=1}^s\sqrt j\gg s^{3/2}\). Hence \(s=O(t^{2/3})\); choosing that many from at most \(2t^2\) indices gives (8). The degree-\(t\) zero-factor padding is uniquely determined by the choices.

For each \(1\le t\le R\), a chosen annihilator and first \(t\) digits (at most \(2^t\) choices) fix the matched initial \(L-R+t\) digits of the prime. At most \(2^{R-t}\) different unmatched suffixes remain. Thus the number of possible bit-length-\(L\) words passing (2) is at most
\[
     {\cal A}(R)=2^R\exp(O(R^{2/3}\log(2+R)))
                            =2^R\exp(o(R)).                  \tag{9}
\]
The sum over \(t\le R\) is absorbed in the stated error. All implicit constants here are absolute; for bounded \(R\) use the corresponding fixed constant.

There is a stronger separate count for the normalized odd multiplier \(w\) in (4), uniformly over all permitted bit lengths and all such primes. It divides a nonzero integer \(2^t Q(1/2)\) of size at most \(3^R\) for some \(t\le R\) and one of the squarefree cyclic factor sets in (8). Every positive integer at most \(3^R\) has at most \(\exp(o(R))\) positive divisors uniformly as \(R\to\infty\): split its primes into those at most \(\sqrt R\), at most \(\sqrt R\) in number, whose exponents are \(O(R)\), and the other primes, whose total exponents are \(O(R/\log R)\). The logarithm of the corresponding divisor-count product is \(O(\sqrt R\log(2+R)+R/\log(2+R))=o(R)\). Combining with (8), the number of distinct possible normalized odd multipliers satisfies
\[
                     {\cal B}_0(R)=\exp(o(R)),                \tag{10}
\]
with explicit logarithmic upper bound \(O(R^{2/3}\log(2+R)+R/\log(2+R)+\sqrt R\log(2+R))\). This bound holds even when the rational extension and the recurrence are chosen adaptively from the actual prime.

For the multiplicatively dependent affine representations, (10) yields a genuinely smaller menu. Write \(|c|=c_0^a\) with \(c_0>1\) an integer which is not a proper power. If \(2,|c|,D/|r|\) are multiplicatively dependent, since the latter two are odd a dependence, by taking \(2\)-adic valuations, must have zero exponent on 2. Their prime valuations and the primitive exponent vector of \(c_0\) then give \(D/|r|=c_0^j\) for an integer \(j\). Coprimality \((D,|r|)=1\) ensures each ratio determines the ordered pair uniquely, and (5) bounds \(|j|=O_c(R)\). The two signs of \(r\) are the only further choice there. Given a bit length \(L\), (5) allows \(O(1+R)\) exponents \(k\), and (10) bounds the multipliers. Each tuple determines at most one candidate integer \(p=(D2^k-r)/w\). Therefore the number of candidate primes of bit length \(L\) with **any normalized dependent representation furnished by this method** is at most
\[
                           {\cal B}(R)=\exp(o(R)).            \tag{11}
\]
This is not the count of unrestricted affine representations with an arbitrary short multiplier: the additional subexponential divisor bank is a consequence of the actual digit recurrence. In (11), polynomial factors in \(R\) are absorbed into the same error, with constants depending on the shift.

## 4. Uniform actual ordinary and native square-owner deletion

On \(X<n\le2X\) restrict to actual owners \(p>X\), with bit length \(L\). Let \(R_*(X)\ge1\) be an integer cap, and define
\[
 R_L=\min\left\{R_*(X),\
                  \left\lfloor\frac{\sqrt{8L+9}-3}{2}\right\rfloor
             \right\}.
\]
Use the screen (2) with \(R=R_L\), which automatically satisfies (1). This also screens every prime with a dependence for a smaller positive \(R\le R_L\), since increasing the rectangular width restricts the same previous column dependence to a smaller number of rows, preserving rank deficiency. We only count actual contacts with primes passing the screen, and use the universal bounds (9) and (11) at \(R_*=R_*(X)\) (enlarge their constants to make these upper bounds monotone).

By (6) their permitted lengths satisfy
\[
                        L\ll_c\sqrt{X R_*},
               \qquad L\gg\log X.                             \tag{12}
\]
For ordinary primes the square-hit period is \(p\,\operatorname{ord}_p(2)>X\), so each actual candidate contributes at most one row. Summing (9) over (12) gives the number of hit rows bounded by
\[
                 \ll_c {\cal A}(R_*)\sqrt{X R_*}.              \tag{13}
\]
In particular if \(R_*=o(\log X)\), this is \(X^{1/2+o(1)}\). More generally, for a fixed \(0<\gamma<1/(2\log2)\), if \(R_*\le\gamma\log X\) the bound is \(X^{1/2+\gamma\log2+o(1)}=o(X/\log X)\). This gives density-one exclusion on integer rows and relative-density-one exclusion on prime rows for the entire automatic low-rank screen, without a prime-height cap.

For **all** square owners we distinguish the two sorts of representation in §3. For each candidate choose one normalized representation actually furnished by the recurrence construction; if it is independent, use (9), and if it is dependent, use (11). In the independent branch, the actual generators \(2,|c|,D/|r|\) lie modulo \(p\) in \(\langle2,-1\rangle\) since \(D/|r|\equiv\pm2^{-k}\bmod p\). Choose a small rectangular exponent box for these three rational generators with respective side lengths \(\asymp_c L,L,L/(1+R_*)\), or simply use \(R_L\) in the box if \(R_*\) is larger than permitted at this bit length. Independence makes the rational products distinct, and their numerator and denominator sizes are \(<p^{1/3}\) by (5) and sufficiently small fixed box constants. Nonzero cross differences have size \(<p\) for large \(p\), so the products remain distinct modulo \(p\). Therefore
\[
 T_p=\operatorname{ord}_{p^2}(2)\ \ge\operatorname{ord}_p(2)
                     \gg_c L^3/(1+R_*).
\]
In the dependent branch the two-generator box, now using the genuine support \(-c\in\langle2\bmod p^2\rangle\) with integer absolute values below \(p/3\), gives \(T_p\gg_c L^2\). These are the same elementary order bounds as in the short affine note, but applied to the automatic digit menu.

The true square congruence for a supporting prime selects one residue modulo \(T_p\), irrespective of ordinariness. Thus a candidate costs at most \(1+X/T_p\) integer rows. Summing separately over bit lengths in (12) proves the all-owner integer-row bound
\[
 \ll_c {\cal A}(R_*)\left(\sqrt{X R_*}+
                           \frac{X(1+R_*)}{(\log X)^2}\right)
       +{\cal B}(R_*)\left(\sqrt{X R_*}+\frac X{\log X}\right). \tag{14}
\]
No independent generator hypothesis on the prime word menu is assumed: the dependent candidates have been counted by their much smaller actual multiplier bank (11).

For every fixed \(0<\gamma<2/\log2\), take \(R_*\le\gamma\log\log X\). Then \({\cal A}(R_*)\le(\log X)^{\gamma\log2+o(1)}\), \({\cal B}(R_*)=(\log X)^{o(1)}\), so (14) is \(O(X(\log X)^{-\delta+o(1)})\), where \(\delta=\min\{1,2-\gamma\log2\}>0\). This proves density-one exclusion of the entire automatic low-rank menu, even including native nonordinary squares.

For prime rows there is the same cap \(R_*\le\gamma\log\log X\), \(\gamma<2/\log2\). Indeed for \(T_p<X^{1/2}\) the one actual hit class must be reduced if it contains a prime \(n>X\). The Brun–Titchmarsh bound, with \(\varphi(T_p)\gg T_p/\log\log(3T_p)\), bounds the prime row count per candidate by \(O(X\log\log X/(T_p\log X))\). Summing over the independent lengths gives \(O({\cal A}(R_*)X(1+R_*)\log\log X/(\log X)^3)\); the dependent lengths give \(O({\cal B}(R_*) X\log\log X/(\log X)^2)\). Both are \(o(X/\log X)\) at the stated cap. For \(T_p\ge X^{1/2}\) the integer count per candidate suffices. For the independent branch sum \(1+O(X/\max\{X^{1/2},L^3/(1+R_*)\})\) by splitting at \(L\asymp ((1+R_*)X^{1/2})^{1/3}\); this is \(O({\cal A}(R_*)(\sqrt{XR_*}+(1+R_*)^{1/3}X^{2/3}))\). For the dependent branch split \(1+O(X/\max\{X^{1/2},L^2\})\) at \(L\asymp X^{1/4}\), giving \(O({\cal B}(R_*)(\sqrt{XR_*}+X^{3/4}))\). These too are \(o(X/\log X)\), completing the relative-density-one assertion.

Finally these are simultaneous **actual deletions** on the prior [many-anchor CRT void rows](finite-interval-ac0-crt-void-transfer.md), rather than just separately obtained density-one sets. That theorem's retained integer rows have mass \(X(\log X)^{-o(1)}\) under its stated hypotheses. Both (13) at the strict ordinary cap and (14) at the strict all-owner cap are negligible compared with this mass. Hence one may keep the entire previous void and restricted ordinary-period/native screens and additionally demand that every remaining owner \(p>X\) fails the indicated whole-prime-digit Hankel deficiency test. The previous theorem's assumptions, if using an ERH tame menu, remain unchanged; the new arithmetic deletion itself is unconditional. This is a genuine direct exclusion of automatically recognized prime owners of bounded rational binary-word recurrence complexity. It leaves the unrestricted high-complexity singleton cases and fixed-shift squarefree infinitude unresolved.

### Independent exact finite recognition check

An independent arithmetic checking pass scanned all 43,359 primes in \([2^7,2^{19})\), taking the adaptive largest integer \(R\) with \(R(R+3)/2\le L\) at each bit length. Exactly 54 prime words had the deficient rectangular rational Hankel rank. In all 54 cases the checking pass independently solved the exact rational nullspace relation, extended it to the actual eventually periodic binary sequence, reduced \(Y=U/W\), and verified the normalized exact odd-affine representation \(D2^k=wp+r\), including the coprimality and short-coefficient checks where the asymptotic size condition is applicable. Examples among the deficient prime words include \(257,307,383,409,509\). This scan concerns recognition of prime words, not a claim that these examples are actual supporting primes of the fixed shift. The preceding proofs and actual-owner deletion use no finite-test assumption.
