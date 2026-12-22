# The first weighted factorial-power tiers: an asymptotic for every prime exponent

22 December 2026.

**Result.** Fix a prime \(r\ge2\). Following [Bérczes, Dujella, Hajdu, Saradha and Tijdeman, *Products of factorials which are powers*, Acta Arith. 190 (2019), §3](https://math.unideb.hu/sites/default/files/inline-files/bdhst_revised2.pdf), let \(F^{(r)}_k\) be the set of largest arguments in representations
\[
             \prod_{j=1}^m (a_j!)^{e_j}=y^r,\qquad
             M=a_1>a_2>\cdots>a_m\ge2,\quad
             1\le e_j<r,\quad \sum_j e_j\le k,
\]
together with their convention \(1\in F^{(r)}_k\) for \(k\ge1\). Write \(D^{(r)}_k=F^{(r)}_k\setminus F^{(r)}_{k-1}\). We prove, using classical abc as an explicitly attributed externally certified theorem, that for **every** \(1\le s<r\),
\[
 \#(D^{(r)}_{r+s}\cap[1,X])
    =(C_s-C_{s-1})X^{1/r}+O_{r,\epsilon}(X^\epsilon)
      \qquad(\epsilon>0),                                      \tag{1}
\]
where the constants \(C_s\) are explicit convergent series and
\[
                    0=C_0<C_1<\cdots<C_{r-1}<\infty.
\]
In fact the number of **all representations**, with total weight \(r+s<2r\), whose high-weight group spans at least two consecutive integers is \(O_{r,\epsilon}(X^\epsilon)\). Thus the asymptotic is not merely a density statement about largest arguments. In particular, for every integer \(r\ge3\) and \(r+1\le k<2r\), the number of products of \(k\) **distinct** factorials (all exponents one) that are \(r\)-th powers, with largest argument at most \(X\), is \(O_{r,\epsilon}(X^\epsilon)\).

The general weighted nonconsecutive representation-count estimate holds for any fixed prime power \(r\ge2\), and the distinct-factorial corollary holds for all integer exponents \(r\ge3\), even though (1) is stated only for prime \(r\).

**Dependencies and scope.** The non-elementary inputs are the classical polynomial-radical consequence of abc and the analytic argument of Tao, [*Products of consecutive integers with unusual anatomy*, v3, Lemmas 4.1 and 4.2](https://arxiv.org/html/2603.27990v3#S4) (with its prime-gap and equidistribution inputs). The exact externally certified abc statement is the [Mathlib-only classical statement](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/further/statements/AbcConjecture.lean) in the Alpöge–Anonymous–Claude development; Andrew Sutherland's [independent verification report](https://math.mit.edu/~drew/alpoge-anon-claude/further/#abcconjecture) reports all checks pass. For the polynomial consequence see [Luca and Pomerance, equation (8)](https://math.dartmouth.edu/~carlp/LucaPomeranceNYJM.pdf) or the explicit rational-root argument in [this companion note](factorial-f3-at-most-one-smooth-abc.md#6-an-additional-fixed-length-height-restriction-from-the-same-abc-input). Also use the classical Erdős–Selfridge theorem and Bérczes et al.'s Theorem 2.1 for the first tier. This is AI-assisted mathematics with independent AI proof checking, not a new proof of abc, a formalization of (1), or a claim of priority. For \(r=2\), the unconditional asymptotic with power-saving error was already proved by [Fedir Yudin, October 2026, Theorem 1.1](https://arxiv.org/html/2610.01899v1); the stronger abc-dependent error bound was derived in [the earlier three-factorial note](factorial-f3-erdos-graham-asymptotic.md). The new extension here is to all first weighted tiers for prime exponents. This is separate from the unresolved fixed-shift squarefreeness questions of Erdős #1102.

## 1. Representation structure and shortness

Allow for now any fixed integer \(r\ge2\) and exact total weight \(r+s\), \(1\le s<r\). For a solution with largest argument \(M>2\), Bertrand's postulate supplies a prime \(P\in(M/2,M]\). Its valuation in the product is precisely the sum of weights of the factorials with argument at least \(P\), because \(2P>M\). This positive sum is divisible by \(r\) and below \(2r\), hence equals \(r\).

Consequently there is a unique upper group of consecutive indices in the ordered list of factorial arguments, of total weight \(r\), and a nonempty lower group of total weight \(s\). The upper group has at least two distinct arguments since each weight is less than \(r\). Let \(N\) be its smallest argument, \(H=M-N\ge1\), and \(a<N\) the largest argument of the lower group. Write \(L\) for the lower product of weighted factorials. Cancelling \((N!)^r\) leaves
\[
                 L \prod_{i=1}^H (N+i)^{w_i}=\square_r,        \tag{2}
\]
where \(w_i\) is the sum of upper weights at arguments at least \(N+i\). Each \(w_i\in[1,r-1]\); the weights are nonincreasing, with at most \(r-2\) strict drops. Conversely the upper group is determined by this weight profile: the weight at \(M\) is \(w_H\), the weight at \(N\) is \(r-w_1\), and internal weights are the differences \(w_i-w_{i+1}\). There are \(O_r((H+1)^r)\) possible upper profiles, and \(O_r((a+1)^r)\) possible lower groups with fixed \(a\).

Write \(K=\operatorname{sf}_r(L)\), where \(\operatorname{sf}_r(v)\) is the unique positive \(r\)-power-free integer such that \(v/\operatorname{sf}_r(v)\) is an \(r\)-th power. Every prime in \((a/2,a]\) divides \(L\) to exponent between 1 and \(s<r\), so it divides \(K\). From (2) it must also divide the ordinary interval product \(F=\prod_{i=1}^H(N+i)\). Taking logarithms and using the prime number theorem gives
\[
                a\ll_r H\log M.                               \tag{3}
\]
The interval cannot contain a prime \(p>N\): its valuation in the upper product would be \(w_{p-N}\) (if \(H<N\)) and in the lower product would be zero. To establish \(H<N\) first, if \(H\ge N\), choose \(p\in(M/2,M]\), so \(p>N\), it appears only once among interval terms, and its exponent in (2) is between 1 and \(r-1\), a contradiction. Thus \(M<2N\), and the interval indeed contains no prime.

For any prime \(p>\max(a,H)\) dividing \(F\), there is a unique term \(N+i\) it divides and \(p\nmid L\). By (2),
\[
                 r\mid w_i v_p(N+i),\qquad v_p(N+i)\ge2.       \tag{4}
\]
These are exactly the inputs required in Tao's shortness proof (Lemma 4.2), which uses only \(H<N\), primelessness, (3), and the implication that a prime \(p>H\log^2 N\) dividing a term \(N+i\) satisfies \(p^2\mid N+i\). To see the adaptation directly, argue by contradiction with \(H>\exp((\log N)^{2/3+\eta})\), fix \(P_0=H\log^2N\), and use (3) to ensure \(P_0>a,H\). The prime-gap input gives \(H\ll N^{0.525}\). For \(P_0\le\sqrt{2N}\), the forbidden fractional-part region in Tao's proof excludes a prime in \((P_0,2P_0]\) for which \(p\) divides an interval term but \(p^2\) does not; (4) supplies exactly that exclusion. For \(P_0>\sqrt{2N}\), no such prime can divide any term, and the same one-coordinate argument applies. The contradictions via Tao's smooth weights and Theorem 2.5 are therefore unchanged. Hence
\[
          H\le\exp((\log N)^{2/3+o(1)}),\qquad
          a,H=M^{o(1)}.                                       \tag{5}
\]
The constants and \(o(1)\) are uniform in the permitted weight profiles and lower groups, since (3) and (4) are uniform.

## 2. Near-maximal ordinary radical mass for large intervals

Work in a dyadic endpoint range \(X/2<M\le X\); then \(N\asymp X\). Fix \(\delta>0\), small. The polynomial consequence of abc for the **fixed** polynomial of degree \(B\) with distinct integer roots \(-1,\ldots,-B\) gives
\[
 \log\operatorname{rad}\left(\prod_{i=1}^B(T+i)\right)
                 \ge (B-1-\rho)\log T-O_{B,\rho}(1)
\]
for arbitrary fixed \(B\ge3,\rho>0\). Partition the interval into full blocks of length \(B\), leaving fewer than \(B\) terms. The sum of the logarithmic radicals of the full blocks is at least
\[
          \lfloor H/B\rfloor\big((B-1-\rho)\log N-O_{B,\rho}(1)\big).
\]
A prime \(p>H\) divides no more than one term of the entire interval. Overcounting primes \(p\le H\) across blocks costs at most
\[
            \sum_{p\le H}(H/p+1)\log p=O(H\log(2H)).
\]
By (5) this is \(o(H\log X)\). Choose \(B\) sufficiently large depending on \(\delta\), with \(\rho=1/2\), then \(H_0(\delta)\) large enough to absorb the bounded remainder, and finally \(X\) sufficiently large. Uniformly for \(H\ge H_0\),
\[
       \log\operatorname{rad}(F)\ge(1-\delta)H\log X,\qquad
       \log F\le H\log X.                                    \tag{6}
\]
Only a fixed-degree polynomial radical estimate is used, with no uniformity assumption in its degree.

For each prime \(p>H\) dividing \(F\), if \(p\nmid K\), then its unique interval owner satisfies \(r\mid w_i v_p(F)\) by (2) and \(v_p(F)\ge2\). Therefore the sum of \(\log p\) over these missing primes is at most
\[
              \log F-\log\operatorname{rad}(F)
                       =\sum_{p\mid F}(v_p(F)-1)\log p.
\]
On the other hand, every \(p\mid K\) divides \(F\) necessarily. Consequently
\[
 S:=\sum_{\substack{p\mid K\\p>H}}\log p
 \ge 2\log\operatorname{rad}(F)-\log F-\vartheta(H).
\]
The \(\vartheta(H)=O(H)\) loss is harmless. By choosing the slack in (6) slightly smaller, for every fixed \(0<\delta<1/4\) and sufficiently large \(H_0,X\) we obtain
\[
                   (1-2\delta)H\log X\le S\le H\log X.        \tag{7}
\]
Notice that it is the ordinary radical of the lower product, not the weighted \(r\)-free kernel mass, that enters the sieve. This avoids any loss by a factor \(r-1\).

## 3. Larger sieve in short intervals

Fix \(H\) and a permitted lower group, hence \(K\), for which there is at least one representation in the dyadic range with \(H\ge H_0\). For every \(p>H\) dividing \(K\), equation (2) restricts \(N\bmod p\) to \(-1,\ldots,-H\), independently of the weight profile. Let \(m\) be the number of qualifying starts in an interval of diameter at most \(J=X^{1-3\delta}\). For each such prime the number of ordered pairs of distinct starts congruent modulo \(p\) is at least \(m^2/H-m\), by Cauchy–Schwarz. The sum of \(\log p\) over primes dividing any nonzero difference of two starts is at most \(\log J\). Thus
\[
               (m^2/H-m)S\le m(m-1)\log J .
\]
When \(m\ge1\), rearrangement and (7) give
\[
           m\le \frac{S-\log J}{S/H-\log J}
                    \le H/\delta.
\]
Partition \([1,X]\) into \(O(X^{3\delta}+1)\) such intervals. For each fixed \(H\), lower group and upper profile there are at most \(O_\delta(HX^{3\delta})\) starts. The number of choices for those parameters is \(X^{o(1)}\) by (5) and the fixed-weight bounds in §1. This proves \(X^{3\delta+o(1)}\) representations with \(H\ge H_0\) in the dyadic range.

## 4. Bounded lengths for prime powers

Now suppose \(r=q^v\) is a fixed prime power, \(q\) prime, and \(2\le H<H_0\). All primes exceeding \(\max(a,H)=O_{r,H_0}(\log X)\) that divide a term have valuation divisible by \(q\) by (4), since \(1\le w_i<r\) implies \(r/\gcd(r,w_i)\) is a nontrivial power of \(q\). Thus the \(q\)-power-free kernels of the first two terms are supported on primes at most \(C_{r,H_0}\log X\). They each have at most
\[
             q^{\pi(C_{r,H_0}\log X)}=X^{o(1)}
\]
possibilities, even allowing arbitrary overlap of their small prime supports.

Fix any two such kernels \(U,V>0\). Then
\[
             N+1=U x^q,\quad N+2=V y^q,\quad
             U x^q-V y^q=-1.                               \tag{8}
\]
Here \(x,y\ge1\). To count solutions uniformly, put \(\alpha=(V/U)^{1/q}>0\). The exact difference of powers implies
\[
 0<\alpha-\frac{x}{y}=
 \frac{1}{U y^q\sum_{j=0}^{q-1}(x/y)^j\alpha^{q-1-j}}
 \le\frac{1}{U^{1/q}V^{(q-1)/q}y^q}.
\]
Distinct solutions have distinct rational ratios, since a common ratio determines \(y^q\) by (8); they cannot have the same denominator \(y\) either. If \(y_2>y_1\), both ratios lie on the same side of \(\alpha\), and their absolute difference is at least \(1/(y_1 y_2)\) and at most \(1/(U^{1/q}V^{(q-1)/q}y_1^q)\). Hence
\[
                y_2\ge U^{1/q}V^{(q-1)/q}y_1^{q-1}.
\]
For \(q\ge3\) this gives \(O_q(1+\log\log X)\) solutions (starting with \(y\ge2\)); for \(q=2\) it gives \(O(1+\log X)\) if \(UV\ge2\), while \(U=V=1\) is impossible by the difference of positive squares. In particular the bound is \(X^{o(1)}\) in every case. Each solution determines \(N\). The lower and upper choices add only \(X^{o(1)}\) by (5). This establishes the bounded-length contribution \(X^{o(1)}\).

Combining §§3–4, choosing \(\delta\) sufficiently small for any given \(\epsilon>0\), and summing dyadic ranges, we obtain
\[
\boxed{\ \#\{\text{representations of total weight }r+s,\ H\ge2,\ M\le X\}
              =O_{r,\epsilon}(X^\epsilon)\ }\qquad
(r \text{ a fixed prime power},\ 1\le s<r).                    \tag{9}
\]
For **weights-one representations with any integer \(r\ge3\)** and \(r+1\le k<2r\), the upper group has \(r\) distinct arguments, hence \(H\ge r-1\ge2\). Furthermore \(w_1=r-1\) and \(w_H=1\) are both units modulo \(r\). The large-\(H\) estimate in §3 did not require a prime-power exponent. When \(H\) is bounded, the first and last terms have \(r\)-power-free kernels supported on primes \(O_{r,H_0}(\log X)\), by those two unit weights. Fixing these kernels \(U,V\) gives \(Ux^r-Vy^r=-(H-1)\). The same rational-ratio separation proof as (8) gives \(y_2\ge y_1^{r-1}/(H-1)\) for successive denominators. This is at least twice \(y_1\) once \(y_1\) exceeds a sufficiently large constant depending on \(H_0,r\), and the finitely many smaller denominators each admit at most one numerator. Thus the bounded-length count is again subpolynomial. This proves the distinct-factorial corollary for every integer exponent, including those with multiple distinct prime factors.

The same proof of (9) works for any fixed integer \(r\ge2\) under the additional restriction that some fixed prime \(q\mid r\) divides \(r/\gcd(r,w_i)\) for every interval weight \(w_i\) (or just for the two selected positions in the bounded-length argument). The large-length portion needs no such restriction and holds for arbitrary \(r\).

## 5. Consecutive upper arguments and the exact constants (prime exponent)

Now let \(r\) be prime. For a lower group \(\mathcal L\), write \(L(\mathcal L)=\prod(a_j!)^{e_j}\) and \(a(\mathcal L)=\max a_j\). Define \(\mathscr L_s\) to be the set of all such nonempty lower groups of total weight exactly \(s\), with distinct arguments at least 2, and put
\[
 \mathcal K_s=\left\{\operatorname{sf}_r(L(\mathcal L)^h):
             \mathcal L\in\bigcup_{t=1}^s\mathscr L_t,\quad
                 1\le h<r\right\},
 \quad C_s=\sum_{D\in\mathcal K_s}D^{-1/r},\quad C_0=0.
                                                               \tag{10}
\]
The sets are sets of **distinct** integers; all \(D>1\). Indeed for each prime \(p\in(a/2,a]\), \(v_p(L)\in[1,s]\), so \(h v_p(L)\not\equiv0\bmod r\) for prime \(r\); hence
\[
                          D\ge \exp(ca)                       \tag{11}
\]
for some \(c>0\) and all sufficiently large \(a\). The number of lower groups with maximal argument \(a\) is \(O_r((a+1)^r)\). This proves convergence of (10) and that there are \(O_r((\log(2X))^r)\) candidate groups with \(D\le X\).

For \(H=1\), the upper group consists of just \(M=N+1\) and \(N\), having weights \(b\) and \(r-b\) respectively for \(1\le b<r\). Then (2) reads \(LM^b=\square_r\). Since \(b\) is invertible modulo prime \(r\), it is equivalent to
\[
                   M=Du^r,\qquad
   D=\operatorname{sf}_r(L^h),\quad h\equiv-b^{-1}\pmod r,
       \quad 1\le h<r,\quad M>a+1.                           \tag{12}
\]
Thus the union of consecutive-upper endpoint families for exact weights at most \(r+s\) consists of the mutually disjoint \(r\)-free-kernel families \(Du^r\) with \(D\in\mathcal K_s\), with only the lower cutoff in (12). The lower cutoff excludes at most finitely many integers: (11) implies \(D>a+1\) for sufficiently large \(a\), and all remaining candidate groups are finite. Distinct \(D\)'s correspond to disjoint sequences \(Du^r\). The count through \(X\) is consequently
\[
                 C_s X^{1/r}+O_r((\log(2X))^r).
\]
For clarity, truncate at \(a\le B\log X\) with \(B\) sufficiently large. Rounding each retained term costs \(O(1)\); by (11) the main-term tail beyond this bound is \(O(1)\) even counted with multiplicity. Groups below the cutoff with \(D>X\) each have main-term contribution at most one and can be included in the rounding error. The same argument applied to the indexed series
\[
                  R_s=\sum_{\mathcal L\in\mathscr L_s}
                          \sum_{h=1}^{r-1}
                      \operatorname{sf}_r(L(\mathcal L)^h)^{-1/r}
                                                               \tag{13}
\]
counts all consecutive representations of exact weight \(r+s\) with multiplicity. By (9), the exact-weight representation count is \(R_s X^{1/r}+O_{r,\epsilon}(X^\epsilon)\).

By Bérczes et al.'s Theorem 2.1, the tier \(F^{(r)}_r\) consists exactly of pure \(r\)-th powers (including 1). These are disjoint from the families with \(D>1\). Combining (9) with the endpoint count just proved yields
\[
 \#(F^{(r)}_{r+s}\cap[1,X])=(1+C_s) X^{1/r}+O_{r,\epsilon}(X^\epsilon).
\]
Subtracting the previous tier proves (1).

## 6. Strict positivity of each successive constant

For every \(1\le s<r\), we exhibit a kernel in \(\mathcal K_s\setminus\mathcal K_{s-1}\). For \(s=1\) nonemptiness is immediate, or use the same argument below with the empty prior set. Choose \(s\) consecutive sufficiently large primes
\[
          q_1<\cdots<q_s=A,\qquad q_1>3A/4,
\]
and let \(q_{s+1}\) be the next prime, less than \(1.1 A\). This choice exists by the prime number theorem for fixed \(s\). Set \(L=\prod_{j=1}^s q_j!\). The low pattern has total weight \(s\). Suppose
\[
          \operatorname{sf}_r(L^h)=\operatorname{sf}_r((L')^{h'})
\]
for a pattern \(L'\) of positive total weight \(t<s\) with largest argument \(B\), and \(1\le h,h'<r\).

If \(B\ge q_{s+1}\), then either \(B\ge2A\) and Bertrand supplies a prime \(P\in(B/2,B]\) with \(P>A\), or \(B<2A\) and \(P=q_{s+1}>A>B/2\) works. In either case \(v_P(L')\in[1,t]\), so \(P\) divides its labelled kernel, but \(P>A\) never divides \(L\). Therefore \(B<q_{s+1}<1.1 A\).

For each test prime \(q_j\) with \(1\le j\le s+1\), the valuation of a factorial in either low pattern is simply its indicator of having argument at least \(q_j\), because all factorial arguments are below \(2q_1\). In \(L\) the valuation difference between \(q_j\) and \(q_{j+1}\) is exactly one for \(1\le j\le s\). In \(L'\), the same difference is the total of the weights of its factorial arguments in \([q_j,q_{j+1})\). The kernel equality implies that this difference times \(h'\) is congruent to \(h\ne0\bmod r\). In particular it is positive. There are \(s\) disjoint such intervals, so the total weight of \(L'\) is at least \(s\), contradiction. This proves \(\mathcal K_{s-1}\subsetneq\mathcal K_s\) and \(C_s>C_{s-1}\).

## 7. Single-factorial constants and exact duplicate correction

For \(s=1\), the lower pattern is \(a!\), \(a\ge2\), and let \(D(a,h)=\operatorname{sf}_r((a!)^h)\). The two constants \(C_1,R_1\) have a simple exact relationship. If \(D(a,h)=D(A,h')\) with \(A\ge a\ge2\), take a prime \(p\in(A/2,A]\). Kernel equality forces \(p\le a\le A\); the prime occurs once in each factorial and forces \(h=h'\). Hence, since \(r\) is prime, the equality means
\(\prod_{j=a+1}^A j\) is a perfect \(r\)-th power. By Erdős–Selfridge this is possible for distinct indices only when \(A=a+1=u^r\). Conversely every such pair repeats its kernel, and no three distinct indices share one kernel. It follows that
\[
                 R_1-C_1
                  =\sum_{h=1}^{r-1}\sum_{u\ge2}
                              D(u^r,h)^{-1/r}.                \tag{14}
\]
Computing positive partial sums through \(a=1000\), the distinct-kernel constant is approximately \(5.1940234624\) for \(r=3\), and \(10.2748463652\) for \(r=5\); the representation constants are approximately \(5.3525061783\) and \(10.2750891173\), respectively. These are numerical partial sums, not rigorous decimal enclosures; the exact series (10), (13), (14) are the stated constants. For \(r=2\), \(C_1\) agrees with Yudin's \(2.709751\ldots\) coefficient and (14) specializes to the duplicate correction in the earlier note (which also allowed the harmless \(a=1\)).

For a small exact check in the cube case, enumerating exponent vectors modulo 3 for largest arguments at most 400 gives four distinct-factorial representations of weight four:
\[
  (4,7,8,9),\ (5,23,24,25),\ (9,34,35,36),\ (6,79,80,81).
\]
These are exceptions to consecutive-upper main-term behavior, as (9) permits. No finite classification of such exceptions is asserted.

**Conclusion.** Using the cited external classical abc inequality, every first nontrivial weighted tier below \(2r\) for prime exponent \(r\) has order \(X^{1/r}\), with a positive explicit leading constant and an arbitrary subpolynomial error. All nonconsecutive high-group representations have subpolynomial count, not just their endpoints. This extends the three-factorial square argument by allowing all weight profiles and lower groups under the total-weight bound. It provides no assertion about arbitrary fixed-shift squarefree infinitude for #1102.


## 8. Extension of the first-tier asymptotics to every composite exponent

Added 22 December 2026. In addition to the classical abc input above, use the explicitly stated number-field counting theorem of the Alpöge–Anonymous–Claude development, [ClassGroupsAndFields.lean, \(\mathrm{UnramifiedOutsideWith}\)](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/statements/ClassGroupsAndFields.lean), whose [MIT verification](https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/) reports that every check passes. Its exact statement counts embedded number fields of each fixed degree whose discriminants have all prime divisors in a specified integer \(S\), giving \(O_{D,\eta}(S^\eta)\) for every fixed degree bound \(D\) and \(\eta>0\). The formal statement uses the Mathlib number-field discriminant; the parameters allow choosing an arbitrarily small positive exponent for each fixed \(D\). We use this externally certified input, not a new proof of either it or abc.

With these inputs the earlier nonconsecutive count (9) extends to **every** fixed integer \(r\ge2\), not only prime powers. All first-tier endpoint and representation asymptotics can consequently be written explicitly for composite exponents as well. The treatment of mixed effective exponents below was independently audited within the AI research process.

### 8.1. Mixed-power equation with bounded prime support

We first record the following useful uniform counting lemma. Fix exponents \(p,q\ge2\) that are prime, with \(q\ge3\), and a constant \(C>0\). Let \(A,B,h\) be nonzero integers with \(A,B>0\), all their prime divisors at most \(Y=C\log X\). Then
\[
              A x^p-B y^q=h,\qquad x,y>0,\ x,y\le X            \tag{15}
\]
has \(O_{\epsilon,p,q,C}(X^\epsilon)\) solutions for every \(\epsilon>0\), uniformly in those coefficients.

To prove this, let \(S\) consist of the primes up to \(Y\), enlarged by the fixed primes \(p,q\) if necessary. Work inside one fixed algebraic closure, choosing roots of the fixed coefficients and roots of unity. The field
\[
 K_0=\mathbb Q(\zeta_p,\zeta_q,A^{1/p},h^{1/p})
\]
has bounded degree depending on \(p,q\) and is unramified outside \(S\). Indeed adjoining roots of units of order prime to the residue characteristic is unramified at every prime outside \(S\); this also follows from the binomial and cyclotomic discriminants. For a solution of (15) put
\[
        \lambda_i=A^{1/p}x-\zeta_p^i h^{1/p}
                     \quad (0\le i<p).
\]
Their product is \(B y^q\). For distinct \(i,j\), the difference is a nonzero \(S\)-unit of \(K_0\); all the \(\lambda_i\) are algebraic integers. Thus at every prime outside \(S\) at most one has positive valuation, and each valuation of a \(\lambda_i\) there is a multiple of \(q\). Choose \(\alpha_0^q=\lambda_0,\ \alpha_1^q=\lambda_1\). The extension \(K_1=K_0(\alpha_0,\alpha_1)\) has bounded degree and is unramified outside \(S\). Locally this follows by dividing out an exact \(q\)-th power of a uniformizer at a prime whose valuation is a multiple of \(q\), then adjoining a \(q\)-th root of a unit at residue characteristic prime to \(q\), an unramified operation.

Now \(\alpha_0^q-\alpha_1^q=\lambda_0-\lambda_1\) is a nonzero \(S\)-unit. Hence
\[
                 z_j=\alpha_0-\zeta_q^j\alpha_1
                           \qquad(0\le j<q)
\]
are \(S_1\)-units in \(K_1\), where \(S_1\) consists of its primes over \(S\) and its archimedean places: their product is the indicated unit, and each term is integral outside \(S_1\). Three of them satisfy
\[
  (\zeta_q-\zeta_q^2)z_0+
       (\zeta_q^2-1)z_1+(1-\zeta_q)z_2=0 .
\]
All coefficients are also nonzero \(S_1\)-units. Divide by the last term with its negative sign to get an equation in two \(S_1\)-units summing to 1. The number of its solutions is at most \(3\cdot7^{[K_1:\mathbb Q]+2|S_1|}\) by Evertse's 1984 bound, *On equations in S-units and the Thue–Mahler equation*, Invent. Math. 75, 561–584, [DOI](https://doi.org/10.1007/BF01388644); see also the explicitly stated theorem in the [Evertse–Győry paper on S-unit equations](https://uwaterloo.ca/pure-mathematics/sites/default/files/uploads/documents/bf01393743.pdf). Since \([K_1:\mathbb Q]\) is bounded and \(|S_1|=O_{p,q}(\pi(C\log X)+1)=o(\log X)\), this is \(X^{o(1)}\), uniformly per field. Each such solution gives \(z_0/z_2\); that ratio uniquely gives \(\alpha_0/\alpha_1\), since \(\zeta_q^2\ne1\) and \(\alpha_1\ne0\). The equation \(\alpha_0^q-\alpha_1^q=\lambda_0-\lambda_1\ne0\) then fixes \(\alpha_1^q\) and hence \(\lambda_0\) and \(x\); \(y\) is uniquely fixed by (15).

Finally the number of possible \(K_1\) is \(O_{\eta,p,q}((\prod_{\ell\in S}\ell)^\eta)=O_{\eta,p,q,C}(X^{O_C(\eta)})\) by the stated field-counting theorem and \(\vartheta(Y)=O(Y)\). Choose \(\eta\) arbitrarily small, then multiply by the per-field \(X^{o(1)}\) bound. This proves (15). The case of both exponents two is supplied by Tao's uniform Pell equation bound for polynomial-height coefficients and nonzero difference (in the factorial application the coefficients have height \(\le2X\)). If only one exponent is at least three, exchange the two terms and change the sign of \(h\) when necessary to put it second in (15). The proof also works with an extra bounded factor in the prime-support cutoff; in particular all its hypotheses hold for the fixed-length factorial application.

### 8.2. Completing the nonconsecutive representation estimate

For composite \(r\), the only missing step in (9) was the bounded-length range. Keep the notation of §1 and suppose \(2\le H<H_0\). By (3), \(a=O_{H_0}(\log X)\). For each of the first two labels \(N+i\), choose a prime \(q_i\mid r/\gcd(r,w_i)\), and write it as
\[
                         N+i=D_i x_i^{q_i}.
\]
Here \(D_i\) is its \(q_i\)-power-free kernel, supported on primes at most \(C_{H_0}\log X\), since every prime greater than \(\max(a,H)\) occurs in a unique label and (4) forces its valuation divisible by \(q_i\). There are \(X^{o(1)}\) possibilities for \(D_1,D_2\). Their corresponding mixed powers differ by exactly one. If both exponents are two, use the Pell bound; otherwise use (15) after reorienting terms if necessary. This proves the \(X^{o(1)}\) bounded-length count for all integer \(r\), hence completes (9) with no prime-power restriction.

For total weight exactly \(r\) (no lower pattern), the same \(O_\epsilon(X^\epsilon)\) conclusion holds for \(H\ge2\). Indeed the profile after removing the power of its smallest factorial consists of a single nonzero-weight consecutive block of length \(H\), and \(H=X^{o(1)}\) by the short nonzero-profile theorem. Every prime \(p>H\) dividing the unweighted block product \(F\) has valuation \(\ge2\) as in (4), giving \(\log\operatorname{rad}(F)\le\tfrac12\log F+\vartheta(H)\). The fixed-block abc estimate (6) contradicts this for \(H\ge H_0\) sufficiently large, since \(N\asymp X\) and \(H=X^{o(1)}\). For bounded \(H\ge2\) use the mixed-power lemma exactly as above, now with the two first kernels supported on primes at most \(H\). Total weight below \(r\) is impossible for \(n>1\) by Bertrand's postulate.

### 8.3. Exact-weight representation asymptotics for composite \(r\)

For \(0\le s<r\), define \(\mathscr L_s\) as in §5, with \(\mathscr L_0\) the empty pattern \(L=1\). For any integer \(b\in[1,r-1]\) set
\[
         g=\gcd(b,r),\quad d=r/g,\qquad
        h\equiv-(b/g)^{-1}\pmod d,\quad 1\le h<d .
\]
The condition for two consecutive upper arguments \(M,N=M-1\) with upper weights \(b,r-b\) is \(L M^b=\square_r\). It is equivalent to \(L=L_0^g\) for an integer \(L_0\) and
\[
                  M=D u^d,\qquad D=\operatorname{sf}_d(L_0^h),
                        \qquad M>a+1,                       \tag{16}
\]
where \(a\) is the largest lower argument (ignore this restriction for the empty pattern, aside from \(M\ge3\)). Each \(b\) and lower pattern specifies a distinct representation for each eligible \(M\).

For \(d>1,\ d\mid r\), define \(R_{s,d}\) as the sum of \(D^{-1/d}\) over the eligible exact-weight-\(s\) lower patterns and \(b\) yielding \(d\), counting repetitions. If \(s=0\), this gives \(R_{0,d}=\varphi(d)\). For \(s\ge1\), the primes in \((a/2,a]\) have exponents in \(L\) between 1 and \(s<r\). Eligibility requires these exponents divisible by \(g\), so their quotient is in \([1,d-1]\); multiplication by \(h\) does not vanish modulo \(d\). Thus \(D\ge\exp(c a)\) as before. Since there are only \(O_r((a+1)^r)\) lower patterns, the series converge exponentially in the maximum lower argument. Counting (16), including the finite lower-cutoff exceptions, gives the following exact-weight representation count, with our weight convention at \(M=1\) harmless:
\[
 \boxed{\quad\#\{\text{weight }r+s\text{ representations},\ M\le X\}
      =\sum_{\substack{d\mid r\\d>1}}R_{s,d}X^{1/d}
                              +O_{r,\epsilon}(X^\epsilon).\quad}       \tag{17}
\]
To justify the error, truncate all lower maxima at \(B\log X\) for \(B\) sufficiently large depending on \(r\), so that larger kernels cannot be \(\le X\), and the main-term tail above the cutoff is \(O(1)\). Rounding introduces at most a polylogarithmic error (\((\log X)^{O_r(1)}\) terms). For each fixed \(a\) the inequality \(M>a+1\) excludes finitely many \(u\); for all sufficiently large \(a\) it excludes none since \(D>a+1\), so overall this is a finite error. Finally all nonconsecutive representations were bounded in §8.2.

### 8.4. Endpoint tiers and intersections of different powers

To express the distinct largest-argument count, put \(\mathcal J=\{d:d\mid r,\ d>1\}\). For each \(d\in\mathcal J\) let \(\mathcal A_{s,d}\) consist of the **distinct** \(d\)-free kernels \(D\) from (16) for lower weight at most \(s\), including \(D=1\) from the empty pattern. At length one the endpoint families are \(\{D u^d:u\ge1\}\). Up to finitely many lower-argument exceptions, they generate all endpoints of weights at most \(r+s\), except for the \(O_\epsilon(X^\epsilon)\) nonconsecutive representations.

For a nonempty subset \(I\subseteq\mathcal J\), put \(\ell_I=\operatorname{lcm}_{d\in I}d\). For each choice \(D_d\in\mathcal A_{s,d}\) for \(d\in I\), the corresponding endpoint families have a nonempty intersection precisely when the simultaneous congruences
\[
           e_p\equiv v_p(D_d)\pmod d \qquad (d\in I)
\]
are compatible for all primes \(p\). Under this compatibility fix the unique \(0\le e_p<\ell_I\) satisfying all congruences. Then the intersection consists of \(K u^{\ell_I}\), where \(K=\prod_p p^{e_p}\); only primes dividing at least one \(D_d\) can have \(e_p>0\). Distinct kernel tuples for the same \(I\) give disjoint intersection families since reducing \(K\) modulo each \(d\) in valuation recovers its tuple. Define
\[
   B_{s,I}=\sum_{\substack{D_d\in\mathcal A_{s,d}\ (d\in I)\\
                        \text{compatible tuple}}} K^{-1/\ell_I}.
\]
These sums converge: \(K\ge \max_{d\in I}D_d\) because each canonical \(e_p\) is at least its residue modulo \(d\), and every \(D_d>1\) grows exponentially in the maximum argument of a lower pattern producing it. Choose one minimal-maximum-argument pattern per distinct kernel to enumerate without multiplicity; the number of tuples with maximum argument \(\le B\) is bounded by a fixed polynomial in \(B\), so the series has an exponentially decaying tail. The all-ones tuple contributes just 1. As in §8.3, truncating all arguments at a sufficiently large \(B\log X\) permits uniform polylogarithmic rounding and \(O(1)\) main-term tails.

Inclusion–exclusion over the finite divisor set \(\mathcal J\) therefore proves
\[
 \boxed{\displaystyle
  \#(F^{(r)}_{r+s}\cap[1,X])=
     \sum_{\varnothing\ne I\subseteq\mathcal J}
        (-1)^{|I|+1}B_{s,I}X^{1/\ell_I}
            +O_{r,\epsilon}(X^\epsilon),\qquad 0\le s<r .}    \tag{18}
\]
Taking successive differences gives corresponding explicit finite power-sum asymptotics for all the minimal-weight first tiers, including composite exponents. For prime \(r\) the divisor set contains just \(r\); the endpoint formula reduces exactly to (1) and (10) after subtraction. For composite \(r\), intersections of different power progressions are essential: retaining only the smallest prime divisor's families could miss smaller-order terms, and one must not assert strict leading-order positivity for every minimal tier without checking the local kernels.

This finishes the first-tier counting generalization to all exponents using the two specifically named external certified number-theory inputs. The full **density** classification above these sparse tiers remains unconditional independently of them, by [the separate all-tier density proof](factorial-weighted-all-tier-densities.md).
