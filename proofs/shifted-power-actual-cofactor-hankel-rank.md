# Exact finite Hankel-rank bounds for digit strings of shifted-power cofactors

AI-assisted partial result, 27 December 2026. The proofs are elementary and unconditional. They give exact algebraic restrictions on the actual integer cofactor at every indicated prime-power contact, without a statistical assumption about its digits or wild phase. They do **not** count unrestricted square owners or prove fixed-shift squarefree infinitude in Erdős #1102.

## 1. A finite alphabet forces a genuinely periodic extension after a long enough recurrence match

Let \(\mathcal A\subset\mathbb Z\) be a fixed finite alphabet of \(q\ge2\) elements, with \(A=\max(1,\max_{\alpha\in\mathcal A}|\alpha|)\). Write
\[
 \epsilon_{\mathcal A}=\mathbf1_{\{0\in\mathcal A\}},\qquad
 C_{\mathcal A}(t)=\binom{t+q}{q}-\epsilon_{\mathcal A}
 \quad(t\ge1).
\]
Suppose a sequence \((y_i)_{i\ge0}\) over \(\mathbb Q\) satisfies a homogeneous linear recurrence of order \(t\ge1\), with leading coefficient normalized to 1, and that its first \(L\ge C_{\mathcal A}(t)\) entries belong to \(\mathcal A\). Then every entry belongs to \(\mathcal A\), and the sequence is eventually periodic.

Indeed, on the state \(s_i=(y_i,\dots,y_{i+t-1})\) the recurrence is a fixed linear transformation \(s_{i+1}=U s_i\) on \(\mathbb Q^t\). The polynomial
\[
 F(Y)=\prod_{\alpha\in\mathcal A}(Y-\alpha)
\]
vanishes precisely on \(\mathcal A\). The sequence \(F(y_i)\) is a linear functional on the orbit of the direct sum of the symmetric powers of \(U\) of degrees 0 through \(q\), omitting degree 0 if \(F(0)=0\). (Use the monomials in the \(t\) state coordinates as explicit coordinates of each symmetric power.) Its state dimension is at most \(\sum_{k=0}^q\binom{t+k-1}{k}-\epsilon_{\mathcal A}=C_{\mathcal A}(t)\). Cayley–Hamilton gives a homogeneous recurrence of this order for \(F(y_i)\), with leading coefficient 1, including when \(U\) is singular. Its first \(C_{\mathcal A}(t)\) values are zero, so every value is zero by forward induction. There are only \(q^t\) different states once all digits are in the alphabet. A repeated state gives an eventually periodic trajectory under the same deterministic transformation.

For the ordinary binary alphabet \(\{0,1\}\), the dimension is exactly the upper bound \(t+\binom{t+1}{2}\) furnished by the linear and quadratic monomials. In particular no quantitative root separation, integrality of the original recurrence coefficients, or infinite recurrence hypothesis on the input block is used.

## 2. The denominator of a bounded periodic recurrence and its compulsory cyclotomic supply

Let \(b\ge2\) be an integer, and let the eventually periodic integer sequence above satisfy a recurrence of order \(t\). Its generating function has \(G(z)=P_0(z)/B(z)\) over \(\mathbb Q\), where \(B(0)=1,\deg B\le t,\deg P_0<t\); these assertions follow by multiplying the power series by the reversed normalized recurrence polynomial. Because the sequence is eventually periodic with some period \(T'\ge1\), its **reduced** denominator \(Q(z)\), normalized by \(Q(0)=1\), divides \(1-z^{T'}\) in \(\mathbb Q[z]\). Thus \(Q\) is an integer polynomial and a product of *distinct* cyclotomic polynomials (with the constant normalization for \(\Phi_1\)); no multiplicities occur. The reduced numerator \(P=QG\) is integral coefficientwise and \(\deg P<t\), since reduction only cancels factors of \(P_0\). If \(G\) is identically zero then take \(Q=1,P=0\).

Consequently the rational number \(Y=\sum_{i\ge0}y_i b^{-i-1}\) has the expression
\[
 Y=\frac{b^{t-1}P(1/b)}{b^{t}Q(1/b)},
 \qquad \left|b^{t}Q(1/b)\right|\le (b+1)^t.                 \tag{1}
\]
Both displayed numerator and denominator are integers; the denominator bound follows from the product of \(|b-\zeta|\le b+1\) over the cyclotomic roots, plus a factor \(b^{t-\deg Q}\) for the possible transient. This proves the stated denominator bound even if the recurrence has nilpotent roots or the eventually periodic sequence has a nonzero transient. The zero-order all-zero extension has denominator 1.

Here is a stronger restriction on the available cyclotomic factors. Let \(p\nmid b\) be an odd prime, \(d=\operatorname{ord}_p(b)\), \(s=v_p(b^d-1)\ge1\). If \(p^e\), \(e\ge1\), divides the reduced denominator of \(Y\), then
\[
              t\ \ge\ \deg Q\ \ge\
       \mathcal K_b(p^e):=\varphi(d)\,p^{\max(0,e-s)}.           \tag{2}
\]
To prove this, note that \(p\nmid b\) so the denominator of (1) gets its whole \(p\)-valuation from the cyclotomic evaluations \(\Phi_k(b)\) for included factors \(k\). The equality of evaluations up to sign follows from reciprocity of cyclotomic polynomials (including the sign for \(k=1\)). The exact valuation list is
\[
 v_p(\Phi_k(b))=
 \begin{cases}
 s,&k=d,\\
 1,&k=dp^j,\ j\ge1,\\
 0,&\text{otherwise}.
 \end{cases}                                                    \tag{3}
\]
For clarity, this list follows just from \(v_p(b^u-1)=0\) if \(d\nmid u\) and \(v_p(b^u-1)=s+v_p(u/d)\) if \(d\mid u\), by odd-prime lifting the exponent. Summing the displayed candidate list over \(k\mid u\) gives exactly the latter valuations, and Möbius inversion makes the list unique.

Since \(d\mid p-1\), the degrees of these factors are \(\varphi(d)\) and \(\varphi(d)(p-1)p^{j-1}\). If \(\Phi_d\) is included, supplying \(e\) requires at least \(k_0=\max(0,e-s)\) further factors; choosing the \(k_0\) cheapest degrees costs \(\varphi(d)(1+\sum_{j=1}^{k_0}(p-1)p^{j-1})=\varphi(d)p^{k_0}\). If \(\Phi_d\) is omitted, at least \(e\) further factors are needed, costing at least \(\varphi(d)(p^e-1)\ge\varphi(d)p^{k_0}\). This proves (2). It only uses the reduced denominator of the represented rational number, so no uniqueness of an arbitrary signed-digit expansion or exact period assumption is needed.

For the canonical fractional expansion of a reduced rational \(u/p^e\), \(0<u<p^e\), this has an even more precise compulsory-support interpretation. Its actual digit period is \(T=dp^{k_0}\), since the long-division remainder has that period and matching full tails identifies the remainder. Hence \(Q\mid 1-z^T\). If \(e>s\), all \(\Phi_d,\Phi_{dp},\dots,\Phi_{dp^{k_0}}\) must occur in the reduced \(Q\): the product of all available \(p\)-positive factors has \(p\)-valuation exactly \(e\), and omitting any would lose required denominator valuation. If \(e\le s\), \(\Phi_d\) is the only available \(p\)-positive factor and must occur. For an ordinary prime \(s=1\) and a square contact \(e=2\), the compulsory degree is exactly \(p\varphi(d)\), not just \(p-1\). At a native square prime it is \(\varphi(d)\).

## 2.1. Composite denominators: exact minimum cyclotomic degree for the valuation constraints

For any \(D>1\) coprime to \(b\), the preceding argument can use all its odd prime factors at once. Write \(e_p=v_p(D)\), \(d_p=\operatorname{ord}_p(b)\), \(s_p=v_p(b^{d_p}-1)\) for odd \(p\mid D\). If the reduced denominator of the represented rational number is \(D\), the squarefree cyclotomic denominator must supply the simultaneous valuation constraints
\[
 \sum_{k\in I}v_p(\Phi_k(b))\ge e_p
            \qquad(\text{odd }p\mid D),
\]
where \(I\) is its set of cyclotomic indices. This gives the stronger lower bound
\[
 t\ge\deg Q \ge \mathcal K_b^*(D)
       :=\min_I\sum_{k\in I}\varphi(k),                         \tag{9}
\]
the minimum over finite sets satisfying these explicit constraints. The minimum need not be realized by the actual generating function. For a canonical reduced fraction of denominator \(D\), the permitted indices may further be restricted to \(k\mid\operatorname{ord}_D(b)\), since its digit period is that order.

One immediate explicit lower bound is
\[
 \mathcal K_b^*(D)\ \ge\
 \max\left\{
     \max_{\text{odd }p\mid D}\mathcal K_b(p^{e_p}),\
     \sum_{\text{odd }p\mid D}
       \varphi(d_p)\big(p^{\max(0,e_p-s_p)}-1\big)
     \right\}.                                               \tag{10}
\]
Indeed at least \(\max(0,e_p-s_p)\) of the indices \(d_pp^j\), \(j\ge1\), are required for each \(p\). These lifting indices have largest prime factor \(p\), since \(d_p\mid p-1\), so the required lifting-index families for distinct \(p\) are disjoint. Sum their least possible degrees; do not count the base factors \(d_p\) in this sum because a base index may also support other primes as base or lifting indices.

In fact the minimum in (9), not just (10), has an exact finite greedy algorithm. Process the odd prime divisors \(p\) of \(D\) in decreasing order, keeping a set \(S\) of selected indices. At prime \(p\), first compute the valuation already supplied by \(S\) using (3). If it meets \(e_p\), do nothing. Otherwise add the base index \(d_p\) if absent, then if a deficit remains add the cheapest unused indices \(d_pp^j\), \(j\ge1\), in increasing order of \(j\), stopping when the constraint is met. All indices in a step support its prime, so the algorithm terminates. In the canonical restricted-index version every needed index is available: \(d_p\mid T=\operatorname{ord}_D(b)\), and the available lifting indices are precisely \(1\le j\le v_p(T)\); the total available valuation \(s_p+v_p(T)\) is at least \(e_p\).

Here is the exact exchange proof. Inductively take a minimum-cost cover containing the already selected set \(S\), which meets all constraints at primes larger than the current \(p\). If there is a deficit at \(p\) and its base \(d_p\) is not in \(S\) or this cover, the cover must contain a new lifting index for \(p\) outside \(S\). Replacing one such index by the base cannot hurt the \(p\)-constraint because \(s_p\ge1\), cannot hurt any already met larger-prime constraint since those are met by \(S\), and cannot hurt smaller-prime constraints: a lifting index for \(p\) has largest prime factor \(p\), whereas every base or lifting index at a smaller prime \(q\) has all prime factors at most \(q<p\). The replacement strictly saves degree because \(\varphi(d_p)<\varphi(d_pp^j)\), contradicting optimality. Thus the selected base can be assumed in the minimum cover. Any remaining deficit requires that number of new lifting indices outside \(S\); they each supply exactly one and choosing the cheapest ones by exchanging larger-degree ones preserves the other constraints for the same reason. The enlarged \(S\) is therefore contained in some minimum cover. A step without deficit imposes no new restriction. At termination \(S\) meets all odd-prime constraints and is contained in a minimum cover, proving that it has exactly the minimum cost.

For an even part of \(D\) (possible only for odd \(b\)), (9) deliberately ignores the \(2\)-valuation, so remains a valid lower bound. For \(b=2\), every admissible \(D\) is odd and no valuation constraint is dropped. One may replace the \(\mathcal K_b(D)\) in (6) by the stronger \(\mathcal K_b^*(D)\) without any other change in its proof. The restricted version with \(k\mid T\) is justified when the digits are canonical because, after the exact rational equality, the extension is the same canonical nonterminating expansion and its reduced denominator divides \(1-z^T\). For signed alphabets use the unrestricted version of (9). This is an exact valuation-capacity calculation, not a promise that the selected cyclotomic factors suffice to produce the actual digit sequence.

## 3. Local Hankel matrices of the actual cofactor

Fix \(b,c\in\mathbb Z\), \(b\ge2,\ c\ne0\), and an actual quotient
\[
             H=(b^n+c)/D\in\mathbb Z,\qquad
          D>1,\quad (b,D)=1.
\]
We may take \(D=p^e\) an actual prime-power owner, or more generally any such divisor. Suppose it has a padded length-\(n\) representation with digits \(d_0,\dots,d_{n-1}\in\mathcal A\) in decreasing significance, so
\[
                H=\sum_{i=0}^{n-1}d_i b^{n-1-i}.               \tag{4}
\]
In the canonical case \(\mathcal A=\{0,\dots,b-1\}\), the representation always exists whenever \(0\le H<b^n\), in particular for \(D>|c|\) and \(b^n>|c|\). The general assertion applies to any representation satisfying (4), including bounded signed digits.

Take a contiguous block, starting at \(j\), long enough to define the \(M\times N\) matrix
\[
   \mathscr H_{u,v}=d_{j+u+v},\quad 0\le u<M,\ 0\le v<N,
   \qquad j+M+N-1\le n.
\]
Put \(r=\operatorname{rank}_{\mathbb Q}\mathscr H\), and
\[
 \mathcal K_b(D)=
 \max_{\substack{p^e\parallel D\\p\ \mathrm{odd}}}
             \mathcal K_b(p^e)
\]
(with zero if the set is empty). Define \(t_0\) as the largest nonnegative integer such that
\[
 \begin{split}
   M+t_0&\ge C_{\mathcal A}(t_0) \quad\text{if }t_0\ge1,\\
   C D(1+1/b)^{t_0}&< b^M,\qquad
          C=\frac{2A}{b-1}+|c|+1 .                         \tag{5}
 \end{split}
\]
If not even \(t_0=0\) satisfies the height inequality, the following lower bound is vacuous. Otherwise
\[
           r\ \ge\ \min\{N,\ t_0+1,\ \mathcal K_b(D)\}.         \tag{6}
\]
The dimension condition in (5) is monotone in \(t_0\ge1\), since the discrete increments of \(\binom{t+q}{q}-t\) are nonnegative, so the inequalities also hold for all \(0\le t\le t_0\) when the dimension condition is relevant.

For the proof, suppose \(r<N,\ r\le t_0,\ r<\mathcal K_b(D)\). The first \(r+1\) columns are linearly dependent over \(\mathbb Q\). Choose a nonzero dependence on them and let \(t\le r\) be its last nonzero coefficient index. When \(t\ge1\), normalize that last coefficient and use the resulting order-\(t\) recurrence to extend from the first \(t\) digits of the block. The column relation holds in all \(M\) rows, so by induction the recurrence extension \(y_i\) agrees with the actual digits \(d_{j+i}\) for all \(0\le i<M+t\); this uses only digits present in the block because \(t<N\). By (5) and §1 the extension lies in \(\mathcal A\) forever and is eventually periodic. If \(t=0\), the column relation instead gives \(M\) initial zero digits and use the all-zero extension. (If the alphabet excludes zero this case is immediately impossible.)

Define the integer prefix \(S_j=\sum_{i=0}^{j-1}d_i b^{j-1-i}\), where \(S_0=0\), and the exact rational fractional tail (not necessarily in \([0,1)\) for signed digits)
\[
 X_j=\sum_{i=j}^{n-1}d_i b^{-(i-j+1)}
     =b^j H/b^n-S_j
     =\frac{b^j-D S_j}{D}+\frac{c}{D b^{n-j}}.
\]
The fraction \(R_j/D=(b^j-D S_j)/D\) has coprime numerator and denominator because \((b,D)=1\). Since the extension matches its first \(L=M+t\) digits, and both the finite actual tail and infinite extension have coefficients bounded by \(A\), their values differ by at most \(2A b^{-L}/(b-1)\). Therefore
\[
 \left|Y-R_j/D\right|
     \le \left(\frac{2A}{b-1}+|c|/D\right)b^{-L}
     < C b^{-L}.
\]
If the two rational values were different, (1) would give separation at least \(1/(D(b+1)^t)\). Inequality (5) says \(C D (b+1)^t<b^{M+t}=b^L\), contradicting that separation. Thus \(Y=R_j/D\). For \(t=0\) this is impossible because \(D>1\) and \((R_j,D)=1\). Otherwise (2) forces \(t\ge\mathcal K_b(D)\), contradicting \(t\le r\). This proves (6).

For the usual binary alphabet, \(C_{\{0,1\}}(t)=t+t(t+1)/2\), and the first condition in (5) is \(t(t+1)/2\le M\). If \(\log D=o(M)\), or more generally \(\log_b D\le(1-\delta)M\) for fixed \(\delta>0\), the height condition holds for the full threshold \(t_0=\lfloor(\sqrt{8M+1}-1)/2\rfloor\) for large \(M\). In particular any \(m\times m\) local Hankel matrix of an actual binary quotient with \(D=p^e\) has, at this height,
\[
 \boxed{\quad
  \operatorname{rank}_{\mathbb Q}\mathscr H\ \ge\
       \min\!\left\{m,\ \varphi(\operatorname{ord}_p 2)
                 p^{\max(0,e-v_p(2^{\operatorname{ord}_p2}-1))},
              \left\lfloor\frac{\sqrt{8m+1}-1}{2}\right\rfloor+1
            \right\}. \quad}                                  \tag{7}
\]
For ordinary square owners \(p\), the middle term is \(p\varphi(d)\). Thus on every actual row \(p^2\mid 2^n+3\) with \(p\ge n\) ordinary, (7) gives the \((\sqrt2+o(1))\sqrt m\) lower bound at every local \(m\times m\) block satisfying \(\log p=o(m)\). Polynomial-height private square owners satisfy the condition throughout all fixed positive-power block lengths, and the conclusion also holds for superpolynomial heights whenever the displayed block height condition is valid. At all depths \(e\), no ordinary-prime assumption is required for (7); its explicit compulsory term states exactly what happens at native primes.

For any fixed alphabet of cardinality \(q\ge2\), the same argument reaches \(t_0=(q!M)^{1/q}(1+o(1))\) under the same height margin, giving a square-root lower bound for a binary two-element signed alphabet as well, and a cube-root lower bound for \(\{-1,0,1\}\). Every asserted matrix is over rational coefficients, equivalently over real or complex coefficients for an integer matrix. These exact local rank bounds differ from substring diversity, entropy, statistical correlation, and approximate low-rank estimates.

The ordinary polynomial-height density-one consequence follows from a standard elementary actual-order screen. Assume \(b,|c|\) multiplicatively independent (e.g. \(b=2,c=3\)). On \(X\le n\le2X\), every supporting prime outside the fixed base support satisfies \(-c\in\langle b\bmod p\rangle\). If \(d=\operatorname{ord}_p(b)\le Z=X^{2/3-\eta}\), the two-dimensional relation-box collision of side \(O(\sqrt Z)\) gives a nonzero rational marker among \(O(Z)\) pairs of log height \(O(\sqrt Z)\). Independence makes every marker nonzero, so their product log budget is \(O(Z^{3/2})\). Among \(p\ge X^\kappa\) there are \(O(X^{1-3\eta/2}/\log X)\) such primes. Each ordinary square owner has one phase modulo \(p d\), costing \(1+X/(p d)\) rows. The recurrence cost summed over all \(p\ge X^\kappa\) is \(O(X/\log X)\), since \(d\gg\log p\) and \(\sum_{p\ge Y}1/(p\log p)\ll1/\log Y\) by the elementary prime number upper bound. Hence outside a density-zero set of integer rows all such ordinary owners have \(d\gg n^{2/3-\eta}\). Choose \(\eta<1/6\); the elementary lower bound \(\varphi(d)=d^{1-o(1)}\) gives \(p\varphi(d)\gg\sqrt n\). For any fixed \(0<\kappa\le B,\nu>0\), this proves simultaneous \((\sqrt2+o(1))\sqrt m\) local rank lower bounds for **every** ordinary actual owner \(n^\kappa\le p\le n^B\) and every admissible block \(m\ge n^\nu\) on a density-one set of rows. This last density-one argument does not apply to unrestricted native squares: their recurrence need not inflate by \(p\). The pointwise formula (7) still applies to each native owner.

## 4. Exact cyclic rank and folded-rank constraints at every quotient height

There is a separate global restriction requiring no alphabet-size or divisor-height assumptions. Let \(H(z)=\sum_{i=0}^{n-1}d_i z^{n-1-i}\in\mathbb Z[z]\) be any nonzero coefficient polynomial satisfying \(H(b)=(b^n+c)/D\); in particular use the actual canonical or signed digits from (4). For any positive integer \(N\), fold its coefficients modulo \(z^N-1\) and form the \(N\times N\) circulant matrix with those coefficients as a row. Its rational rank is
\[
           N-\deg F,\qquad
           F(z)=\gcd_{\mathbb Q[z]}(H(z),z^N-1)
\]
with the gcd monic. This follows by diagonalizing the circulant by the \(N\)-th roots of unity; the roots of \(z^N-1\) are distinct and the usual circulant orientation only permutes them.

Since \(F\) is a product of distinct cyclotomic factors, its integer evaluation \(F(b)>0\) divides both \(b^N-1\) and \(H(b)\), hence \(b^n+c\). If \(k\) is any signed representative of \(n\bmod N\), it follows that
\[
 F(b)\mid
 \begin{cases}
 b^k+c,&k\ge0,\\
 1+c b^{-k},&k<0.
 \end{cases}                                                    \tag{8}
\]
The second case multiplies the actual congruence by \(b^{-k}\), using \(b^N\equiv1\bmod F(b)\). Whenever the right side is nonzero, \(\deg F=O_b(1+|k|+\log(1+|c|))\). To verify the degree bound, for \(b\ge3\) each cyclotomic root contributes \(|b-\zeta|\ge b-1>1\). For \(b=2\), the formula
\[
 \log\Phi_v(2)=\varphi(v)\log2+
                 \sum_{h\mid v}\mu(v/h)\log(1-2^{-h})
\]
differs from \(\varphi(v)\log2\) by an absolute bounded amount. All but finitely many \(v\) therefore satisfy \(\log\Phi_v(2)\ge\tfrac12\varphi(v)\log2\) (since \(\varphi(v)\to\infty\)), and the finitely many remaining factors contribute only a fixed total degree because \(F\) is squarefree. This proves the claim. In particular for any fixed positive \(c\), at every \(N\mid n\) or \(N=n+O(1)\) the rank defect is bounded by a constant depending only on the shift, base and fixed padding offset.

There is an exact full-rank specialization for the requested fixed independent shift \(b=2,c=3\). If \(N\mid n\), then \(F(2)\mid 4\) by (8); every cyclotomic evaluation at 2 is odd, and each \(\Phi_v(2)>1\) when \(v>1\), since every complex primitive \(v\)-th root \(\zeta\ne1\) satisfies \(|2-\zeta|>1\). It follows that \(F=1\) or \(\Phi_1=z-1\). With canonical nonnegative digits and \(H>0\), \(H(1)>0\), excluding the latter. Thus the folded circulant has **exact full rank \(N\)** for every divisor \(N\) of the actual exponent \(n\), in particular for the original padded length \(n\), independent of \(D\) and prime height. For signed digits the defect is at most 1. This cyclic result uses the entire actual tail identity, rather than any long-division distribution; it neither implies the local Hankel bounds by itself nor excludes an arbitrary high-complexity cofactor.

The local and cyclic assertions are algebraic complexity constraints compatible with actual square contacts. They do not turn the digit representation into an exclusion of unrestricted isolated owners.

### Finite consistency checks

An exact finite subset enumeration reproduced the descending-prime greedy minimum in all 350 tested menus of two to four odd primes at most 100, with valuation demands one to three. Candidate sets included every base index and all first \(e_p\) lifting indices for each prime. Any further index not already a base for another prime would only supply one unit of its own lifting valuation at a greater degree, and is not needed in a minimum, so this comparison tests the full finite minimum. Separately, for \(b=2,c=3\), screening odd primes below 350 and exponents through 500 gave 62 actual square-contact pairs \((p,n)\). At these pairs, 924 local binary Hankel matrices from admissible beginning, middle and ending blocks of row sizes \(8,12,16,20,25,30\) satisfying the exact height check met the stated lower bound using modular elimination over the prime field \(\mathbb F_{65521}\), which certifies the same lower bound on rational rank. All 52 folded circulants checked at divisors of exponents below 130 had full rank over that field, hence over \(\mathbb Q\). These are consistency checks; the preceding proofs do not rely on finite computation.
