# Direct small-prime saturation sieve for additive high-power factorial cofactors

Partial actual-owner exclusion. This is a bounded-term additive family with arbitrary base heights and varying exponents, not a generic singleton square-owner theorem.

Fix \(c\ge1\) integral, \(s=\pm1\), and \(F=n!/c\), \(S=F+s>0\). Let \(n<p\le n^C\), \(p^2\mid S\), \(Q=S/p^2\), with fixed \(C>1\). For sufficiently large \(n\), all primes at most \(n\) divide \(F\) (including fixed primes dividing \(c\)), so \(S,Q\) are coprime to every such prime. Fix a finite list of integer coefficients \(a_1,\ldots,a_t\) with \(t\ge1\), and consider a representation
\[
 Q=\sum_{i=1}^t a_i V_i^{r_i},\qquad V_i\in\mathbb Z,\quad r_i\in\mathbb Z_{\ge1}. \tag{1}
\]
Neither base heights nor exponent sizes are bounded in our sieve statements. In particular cancellations are allowed. The set of possible subset sums of coefficients is
\[
 \mathcal A=\left\{\sum_{i\in I}a_i:I\subseteq\{1,\ldots,t\}\right\},
 \qquad |\mathcal A|\le2^t.
\]

## 1. Local saturation and CRT counting

For an odd prime \(\ell\le n\), call (1) saturated to a positive depth \(k\) if for every term \(i\) at least one of the following holds:
\[
 \ell^k\mid V_i^{r_i}\quad\hbox{or}\quad \varphi(\ell^k)=\ell^{k-1}(\ell-1)\mid r_i.
                                                               \tag{2}
\]
In the second case, if \(V_i\) is an \(\ell\)-unit, Euler's theorem makes its power congruent to one. If \(\ell\mid V_i\), the second condition implies \(r_i\ge\varphi(\ell^k)\ge k\) for odd \(\ell\), so its power vanishes mod \(\ell^k\). Thus each term's unweighted power is zero or one modulo \(\ell^k\), and \(Q\bmod\ell^k\) belongs to the fixed menu \(\mathcal A\). A coefficient \(a_i=0\) causes no problem (one can remove that term); a base \(V_i=0\) also satisfies the vanishing condition for every \(k\). The saturation condition is monotone under decreasing \(k\), because totients of smaller powers divide those of larger powers.

Since \(p^2Q=F+s\), if \(\ell^k\mid F\) and (2) holds, then
\[
 p^2 A_\ell\equiv s\pmod{\ell^k}
 \quad\hbox{for some }A_\ell\in\mathcal A.                \tag{3}
\]
Only menu entries which are \(\ell\)-units can contribute, because \(p>\ell\) and \(s=\pm1\). For each such entry there are at most two possible classes \(p\bmod\ell^k\): odd prime-power units have at most two square roots of a given unit (cyclicity, or simple-root lifting). Consequently at most \(2|\mathcal A|\le2^{t+1}\) classes of \(p\) are allowed at this prime power.

For any distinct odd primes in a bank \(E\), with positive depths \(k_\ell\) satisfying (2) and \(\ell^{k_\ell}\mid F\), set
\[
 M=\prod_{\ell\in E}\ell^{k_\ell}.
\]
By the Chinese remainder theorem, (3) restricts \(p\) to at most \((2|\mathcal A|)^{|E|}\) classes modulo \(M\). Thus, if the same fixed bank and depths are used for rows \(X\le n\le2X\), the number of possible actual primes in \(X<p\le(2X)^C\) is at most
\[
 (2|\mathcal A|)^{|E|}\left(\frac{(2X)^C}{M}+1\right).
                                                               \tag{4}
\]
This is an upper bound on all integers in the allowed classes and therefore on primes, independent of the exponents and bases in the different row representations.

We transfer sparse prime sets to rows using the elementary factorial single-prime contact bound: for each fixed prime \(p>X\), only \(O(X^{2/3})\) rows \(X\le n\le2X\), \(n<p\), can satisfy \(p\mid n!+sc\). Indeed list the contacts in order; gaps exceeding \(H\) number \(O(X/H)\), while each positive gap \(j\le H\) begins at a distinct root modulo \(p\) of \(\prod_{v=1}^j(T+v)-1\), of degree \(j\). There are \(O(H^2)\) such shorter gaps; take \(H=\lceil X^{1/3}\rceil\). In particular this bounds square contacts, and since \(p>n\) no factor of \(c\) affects the transfer. This is the same elementary lemma proved in [the factorial cofactor near-full order note](factorial-cofactor-near-full-order.md).

## 2. Uniform adaptive small-prime saturation budget

Fix \(B>0\) and \(\epsilon>0\). On rows \(X\le n\le2X\), consider representations (1) which admit an arbitrary odd-prime bank \(E\subseteq\{\ell:\ell\le B\log X\}\) and depths \(k_\ell\ge1\) satisfying saturation (2), \(\ell^{k_\ell}\mid F\), and
\[
 \sum_{\ell\in E} k_\ell\log\ell\ge
                   (C-1/3+\epsilon)\log X.              \tag{5}
\]
Then every row admitting any such actual owner and these representations belongs to a set of at most
\[
 O_{c,C,B,t,\epsilon}\left(X^{\max(1-\epsilon,\,2/3)+o(1)}\right)
                                                               \tag{6}
\]
rows in \([X,2X]\). In particular they form a density-zero exceptional set. The \(o(1)\) in the exponent depends only on the fixed parameters, not on the adaptive bank, depths, exponents, or bases.

To prove this, put \(L=(C-1/3+\epsilon)\log X\). By monotonic saturation, lower depths or discard primes until the total weight lies in \([L,L+\log(B\log X)]\): start with zero depths and add one allowed depth at a time up to the original bank, stopping upon first crossing \(L\); the last addition costs at most \(\log(B\log X)\). This leaves the conditions (2) and \(\ell^{k_\ell}\mid F\) intact. Therefore it suffices to union over all depth vectors with this bounded total weight. Write \(k_\ell=0\) for primes outside the bank.

There are \(X^{o(1)}\) such vectors, including **unbounded** individual depth possibilities before truncation. To check this, let \(z=(\log X)^{1/2}\). For odd primes \(\ell\le z\), their number is \(O(z)\), and each depth is \(O(\log X)\); the count of their assignments is \(\exp(O(z\log\log X))=X^{o(1)}\). For \(z<\ell\le B\log X\), the number of primes is \(O_B(\log X/\log\log X)\), and each unit of depth costs at least \(\log z=\tfrac12\log\log X\). Thus the sum of their depths is \(O_{C,\epsilon}(\log X/\log\log X)\). A stars-and-bars count bounds their nonnegative-integer depth vectors by a binomial coefficient \(\binom{N+J}{J}\) with both \(N,J=O_{C,B,\epsilon}(\log X/\log\log X)\); this is \(\exp(O_{C,B,\epsilon}(\log X/\log\log X))=X^{o(1)}\). This proves the pattern bound. The given \(\ell^{k_\ell}\mid F\) is retained for each row; we do not need it for all rows while counting a possible prime for a fixed pattern, because (3) is a necessary condition for every admitted row.

Each truncated pattern has \(M\ge X^{C-1/3+\epsilon}\), and \(|E|=O_B(\log X/\log\log X)\). Formula (4) gives at most \(X^{\max(1/3-\epsilon,0)+o(1)}\) primes for this pattern. Taking the union over \(X^{o(1)}\) patterns and applying the contact transfer gives (6). Summing dyadic intervals proves the density-one exclusion (discarded rows with this high-saturation representation have density zero, not all actual square-owner rows).

The proof allows different exponents and any base-divisibility pattern. For example different terms may be units on disjoint prime banks while vanishing on the other banks. There is no requirement that all \(r_i\) have a common large divisor.

## 3. Common lcm-divisor case

A simple explicit consequence takes \(0<\alpha<1\), \(y=\alpha\log X\), and \(L_y=\operatorname{lcm}(1,\ldots,\lfloor y\rfloor)\). Suppose every exponent \(r_i\) in (1) is a multiple of \(L_y\). At each odd prime \(\ell\le y\), take
\[
 k_\ell=1+\left\lfloor\frac{\log y}{\log\ell}\right\rfloor.
\]
Then \(\ell^{k_\ell-1}\mid L_y\) and \(\ell-1\mid L_y\); the two are coprime, hence their product \(\varphi(\ell^{k_\ell})\) divides \(L_y\), and (2) holds. Also \(k_\ell=O(\log\log X)\), whereas
\(v_\ell(F)\ge\lfloor n/\ell\rfloor-v_\ell(c)\gg_{c,\alpha}X/\log X\) for every such \(\ell\) uniformly, so \(\ell^{k_\ell}\mid F\) for all sufficiently large \(X\).

The fixed CRT modulus has logarithm
\[
 \sum_{3\le\ell\le y} k_\ell\log\ell
 =\log L_y+\vartheta(y)-O(\log y)
 =(2+o(1))y=(2\alpha+o(1))\log X
\]
by the prime number theorem in the forms \(\log\operatorname{lcm}(1,\ldots,\lfloor y\rfloor)=\psi(y)\sim y\) and \(\vartheta(y)\sim y\). Here the omitted prime \(2\) costs \(O(\log y)\). Formula (4) and the contact transfer bound the exceptional rows by
\[
 O_{c,C,\alpha,t}\bigl(X^{2/3+\max(C-2\alpha,0)+o(1)}\bigr).
\]
Thus all representations with a common \(L_y\) exponent divisor are excluded on density-one rows whenever \(C<2\alpha+1/3\). In particular \(\alpha\) can be chosen below 1 and near 1 to cover every fixed \(C<7/3\). Positive-coefficient representations with nontrivial bases can have exponents at this scale since \(L_y=X^{\alpha+o(1)}<X\), although no existence is claimed.

## 4. A pointwise menu obstruction at any height

There is a simple stronger obstruction for some fixed coefficient menus and signs, with no upper bound at all on the exterior owner height. Suppose there exists an odd prime \(\ell_0\) not dividing any nonzero entry of \(\mathcal A\) such that
\[
 \left(\frac{s A}{\ell_0}\right)=-1
              \quad\hbox{for every }A\in\mathcal A\setminus\{0\}. \tag{7}
\]
If \(n\ge\ell_0\) is sufficiently large that \(\ell_0\mid F\), (3) at depth one is impossible: all nonzero \(s/A\) are quadratic nonresidues, while zero menu entries cannot contribute. Thus no actual exterior square owner can have such a saturated representation.

For example take \(s=-1\) and nonnegative integer coefficients, at least one positive. Every nonzero subset sum is positive. Let \(m_0\) be eight times the product of all odd primes dividing any nonzero menu entry. By Dirichlet's theorem choose an odd prime \(\ell_0\equiv-1\pmod{m_0}\), larger than all absolute menu entries. Quadratic reciprocity gives \((q/\ell_0)=1\) for every odd prime \(q\mid m_0\): the factor \((\ell_0/q)=(-1/q)\) is cancelled by the reciprocity sign because \(\ell_0\equiv-1\bmod4\). Also \((2/\ell_0)=1\) since \(\ell_0\equiv-1\bmod8\). Consequently \((A/\ell_0)=1\) for every nonzero positive menu entry, whereas \((-1/\ell_0)=-1\); this proves (7). Hence for the negative shift and any such fixed coefficient menu, the common-lcm case in Section 3 is eventually excluded pointwise at every owner height, because \(y\to\infty\) eventually includes this fixed prime.

More generally, (7) exists precisely when none of the finite odd-cardinality products of squareclasses of the rational nonzero values \(sA\) is trivial, allowing repeats to be removed modulo two. Indeed requiring a character of the finite \(\mathbb F_2\)-span of those squareclasses to take value \(-1\) on each generator is consistent exactly under that condition. Such a character is realized by positive-density primes via the elementary multiquadratic Chebotarev theorem (or Dirichlet's theorem and quadratic reciprocity applied to the finite family of squareclasses). If the condition fails, (7) cannot hold; this does not affect the CRT counting in Sections 1--3. In particular the usual positive-shift menu with all coefficients one contains the square entry \(1\), so the pointwise obstruction (7) does not apply to that menu.

## Scope

This is an actual additive factor-profile exclusion, including potentially squarefree cofactors and moving high exponents, without any assumption about the height of the power bases. It uses only the local saturation conditions stated; it gives no reason an arbitrary cofactor must admit a representation of this saturated form. Fixed-shift squarefree infinitude remains open.
