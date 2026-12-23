# Actual exterior square-owner support and the critical sparse-prime threshold for factorial squarefree density

*AI-assisted partial result, 23 December 2026. No priority claim.* This is an unconditional implication from an upper bound on the set of **actual exterior square-owner primes**. No such upper bound is asserted here. It gives a quantitative necessary obstruction to failure of fixed-shift squarefree infinitude, not a resolution of the factorial case of Erdős #1102.

Fix a nonzero squarefree integer \(c\) (squarefree refers to its absolute value). Define
\[
 {\cal W}_c=\left\{p\ {\rm prime}:\ \exists\,1\le n<p,\quad
           n!+c\ne0,\quad p^2\mid n!+c\right\},
 \qquad
 W_c(Y)=\#({\cal W}_c\cap[2,Y]).
 \tag{1}
\]
These are genuine square-depth contacts at physical factorial rows below the prime, not mere ordinary prime factors, formal residue assignments, or the set of base-two Wieferich primes. Excluding zero terms prevents the finitely many possible trivial rows \(n!+c=0\) from contaminating the support.

Let
\[
        L_c=\limsup_{Y\to\infty}
                 \frac{(\log\log Y)^2}{\log Y}W_c(Y)\in[0,\infty].
 \tag{2}
\]
All logarithms are natural and the expression is used only for sufficiently large \(Y\).

**Theorem.** The upper natural density of positive integers \(n\) for which \(n!+c\) is not squarefree is at most \(\min(1,L_c)\). Equivalently the lower natural density of genuinely squarefree shifted factorial values is at least \(\max(0,1-L_c)\). In particular:
- \(W_c(Y)=o(\log Y/(\log\log Y)^2)\) suffices for density one of squarefree rows;
- this includes \(W_c(Y)=O((\log Y)^\alpha)\) for any fixed \(\alpha<1\);
- \(L_c<1\) suffices for infinitely many squarefree rows, indeed positive lower density;
- failure of fixed-shift squarefree infinitude, or even zero natural density of squarefree rows, forces \(L_c\ge1\).

No estimate for the unrestricted actual support function \(W_c\) is supplied. Sections 6–8 sharpen this baseline: the unconditional coefficient is at most 0.77234 in the squarefree case, and the checked-abc combined coefficient is approximately 0.675308. A weaker weighted-liminf support condition suffices for upper (rather than lower) natural density of good rows. The coefficient one comes from the balance of a fixed-prime ordinary fibre bound and the large-prime square-contact spacing bound; it is not an optimality assertion about the true support.

## 1. Internal primes and two actual fixed-prime contact bounds

For sufficiently large \(n\) depending on \(c\), the value \(n!+c\) is positive. Since \(c\) is squarefree, every prime \(p\mid c\) then satisfies \(v_p(n!)\ge2\) and \(v_p(n!+c)=1\). If \(p\le n\) and \(p\nmid c\), it cannot divide \(n!+c\), as \(n!\equiv0\bmod p\). Consequently each nonsquarefree row beyond a fixed starting index has a genuine exterior square owner \(p>n\) belonging to (1). No internal prime can contribute to the asymptotic density under consideration.

Consider an interval of physical rows of length at most \(X\) in the dyad \(X\le n<2X\), with \(X\) large. At a fixed prime \(p\), restrict attention to rows in it with \(n<p\) and \(p\mid n!+c\). Then \(p\nmid c\) automatically. Their number is \(O(X^{2/3})\), with an absolute constant. In fact list the contacting rows increasingly. If two consecutive contacts have gap \(h\ge1\) starting at row \(n\), dividing by the unit \(n!\) modulo \(p\) gives
\[
                      \prod_{j=1}^h(n+j)-1\equiv0\bmod p.
\]
The polynomial in the start is monic of degree \(h\), so at most \(h\) starts modulo \(p\) satisfy it, and all physical starts lie in \([0,p)\). For a positive cutoff \(H<p\), the number of gaps at most \(H\) is therefore at most \(\sum_{h\le H}h\), while there are \(O(X/H)\) larger gaps because their lengths sum to at most \(X\). Taking \(H\) of order \(X^{1/3}\) proves the claim (the actual prime for any contact in this dyad exceeds \(X\)). In particular this same upper bound holds for the subset of square contacts.

There is a second, different bound at the true square depth. If \(n<m<2X\) are two exterior square contacts for the same prime, set \(h=m-n\) and \(R=m!/n!=\prod_{j=1}^h(n+j)>1\). The two divisibilities imply \(p^2\mid c(R-1)\), hence \(p^2\mid R-1\) because \(p\nmid c\). Thus
\[
                 2\log p\le\log(R-1)<h\log(2X).
\]
Consequently the total number of square contacts in this dyad at that fixed prime is bounded above by
\[
               1+\frac{X\log(2X)}{2\log p}.
 \tag{3}
\]
Only real, depth-two contacts are used in (3). The factor 2 would not be available from ordinary divisibility alone.

## 2. Counting the actual support across prime heights

It suffices to prove the theorem for finite \(L_c\); if \(L_c\ge1\) the asserted density bound is already trivial, but the derivation below works for every finite \(L_c\).

Fix \(\varepsilon>0\). From (2), for all sufficiently large \(u\),
\[
                  W_c(e^u)\le (L_c+\varepsilon)\frac{u}{(\log u)^2}.
 \tag{4}
\]
On \(X\le n<2X\), every true square owner is at most
\[
           Y=\sqrt{(\lfloor2X\rfloor)!+|c|},\qquad
           U=\log Y=(1+o(1))X\log X.
\]
In particular \(\log U=\log X+\log\log X+O(1)\). Split the prime support at
\[
                     u_0=X^{1/3},\qquad P_0=e^{u_0}.
\]
For primes \(X<p\le P_0\), use the ordinary fixed-prime contact bound from section 1. For large \(X\), (4) gives \(W_c(P_0)=O((L_c+\varepsilon)X^{1/3}/(\log X)^2)\). Hence the number of dyadic rows hit by any such owner is at most
\[
                      O((L_c+\varepsilon)X/(\log X)^2)=o(X).
 \tag{5}
\]
No graph model or average over varying shifts is used: every counted prime comes from the true exterior support (1).

For the larger owners \(P_0<p\le Y\) sum (3). Their additive \(1\) terms contribute at most \(W_c(Y)=O((L_c+\varepsilon)X/\log X)=o(X)\). For the spacing terms, partial summation in \(u=\log p\) and (4) yield
\[
\begin{aligned}
 \sum_{\substack{p\in{\cal W}_c\\P_0<p\le Y}}\frac1{\log p}
 &\le \frac{W_c(e^U)}U
       +\int_{u_0}^U\frac{W_c(e^u)}{u^2}\,du\\
 &\le (L_c+\varepsilon)
     \left(\frac1{(\log U)^2}+
                     \frac1{\log u_0}-\frac1{\log U}\right).
\end{aligned}
 \tag{6}
\]
The omitted lower boundary term is nonpositive. Since \(\log u_0=\tfrac13\log X\) and \(\log U\sim\log X\), the last bracket is \((2+o(1))/\log X\). Multiplying by \(X\log(2X)/2\), precisely the coefficient in (3), bounds the large-prime spacing contribution by
\[
                     (L_c+\varepsilon)(1+o(1))X .
 \tag{7}
\]
The two factors that produce the coefficient one are the square-depth factor \(1/2\) in (3) and the integrated mass \(1/(1/3)-1=2\) in (6).

Every large nonsquarefree row in the dyad has at least one of these true owners, and multiple owners only overcount such rows. Combining (5)–(7) proves
\[
 \limsup_{X\to\infty}
       \frac{\#\{n\in[X,2X):n!+c\ {\rm nonsquarefree}\}}{X}
         \le L_c .
 \tag{8}
\]
The same upper bound holds for the natural density limsup on \([1,X]\): for any fixed tolerance, partition a long initial segment into consecutive half-open dyads whose starting indices exceed the threshold for (8), and the bounded remaining initial segment. Sum the uniform dyadic bounds and then let the tolerance tend to zero. Integer endpoint rounding costs \(O(\log X)\), negligible. This proves the theorem.

## 3. Additional explicit consequences of the actual-owner count

There is also a pointwise necessary lower bound on the support under failure of fixed-shift squarefree infinitude, independent of (4). In that case every large dyad has \(X+O(1)\) nonsquarefree rows. By the uniform ordinary fibre bound, each actual owner prime covers at most \(O(X^{2/3})\) of them, and all such primes are at most \(Y=\sqrt{(\lfloor2X\rfloor)!+|c|}\). Hence
\[
                          W_c(Y)\gg X^{1/3}.
\]
For arbitrary large \(Y\), choose \(X\) of order \(\log Y/\log\log Y\) sufficiently small that the factorial upper ceiling for the corresponding dyad is at most \(Y\). Monotonicity then gives
\[
                    W_c(Y)\gg_c
                      \left(\frac{\log Y}{\log\log Y}\right)^{1/3}
 \tag{9}
\]
for all large \(Y\) in the hypothetical failure case. This weaker pointwise lower bound supplements, rather than replaces, the stronger necessary largeness of the limsup in (2).

The proof also identifies a weighted obstruction: if all large rows are nonsquarefree and \(L_c<\infty\), the exact square-contact spacing argument forces, for every sufficiently large \(X\),
\[
  \int_{X^{1/3}}^{\log\sqrt{(\lfloor2X\rfloor)!+|c|}}
               \frac{W_c(e^u)}{u^2}\,du
                       \ge \frac{2-o(1)}{\log X}.
 \tag{10}
\]
Indeed the small-prime contribution (5), the large-prime additive terms, and the terminal term \(W_c(e^U)/U\) multiplied by \(X\log(2X)/2\) are all \(o(X)\) under the finite-limsup bound. Thus the integral in the first line of (6) must account for \(X-o(X)\) covered rows via (3), yielding (10). This is a recurring lower bound on a weighted true-owner support count, not an upper bound on that count.

These necessary conditions describe how rare the actual exterior square-owner support would need to be to imply the desired factorial squarefree result. They remain conditional implications; in particular a bound on artificial prime labels or on a digit graph alone does not supply an upper bound on (1).


## 4. Every fixed higher power depth

The same unconditional argument applies to any fixed integer \(r\ge2\) when \(|c|\) is \(r\)-power-free (every prime valuation is less than \(r\)). Define \({\cal W}_{c,r},W_{c,r}(Y)\) exactly as in (1), replacing the condition \(p^2\mid n!+c\) by \(p^r\mid n!+c\), and let
\[
             L_{c,r}=\limsup_{Y\to\infty}
                  \frac{(\log\log Y)^2}{\log Y}W_{c,r}(Y).
\]
Then the upper natural density of rows for which \(n!+c\) is not \(r\)-power-free is at most
\[
                             \min(1,2L_{c,r}/r).
 \tag{11}
\]
Indeed internal primes again cannot furnish depth \(r\) for large rows, since their eventual factorial valuations exceed the fixed valuations in \(c\). The ordinary fixed-prime bound is unchanged. At two depth-\(r\) contacts, \(p^r\mid R-1\), so the factor 2 in the denominator of (3) is replaced by \(r\). The prime ceiling becomes \(Y=((\lfloor2X\rfloor)!+|c|)^{1/r}\), with \(U=\log Y\sim (2/r)X\log X\) and still \(\log U\sim\log X\). All sums (5)–(6) have the same asymptotic constants except for the replacement \(L_c\mapsto L_{c,r}\). Thus (7) becomes \((2/r)(L_{c,r}+\varepsilon)(1+o(1))X\) and the density conclusion follows. In particular failure of \(r\)-power-free infinitude forces \(L_{c,r}\ge r/2\). The result does not infer any restriction on \(W_{c,r}\) from ordinary prime factors or from other bases' Wieferich depth.

## 5. Conditional improvement at the critical support scale, using the radical of a consecutive product

The unconditional critical coefficient can be improved using the named checked rational abc inequality. This is a conditional implication from sparse actual owner support; **no such sparsity is established here**.

Fix an integer \(r\ge2\) and a fixed nonzero integer \(c\). Let
\[
 W_{c,r}(Y)=\#\{p\le Y:\ p\text{ prime and }p^r\mid n!+c
              \text{ for some }1\le n<p,\ n!+c\ne0,\ p\nmid c\}.
\]
For \(r=2\) this is the actual exterior square-owner support used above (the extra (p\nmid c) is automatic at an actual exterior contact). The same proof applies if a larger fixed candidate set of primes replacing this support is used (all but finitely many counted owners must belong to it). Put
\[
 L_{c,r}=\limsup_{Y\to\infty}
            \frac{W_{c,r}(Y)(\log\log Y)^2}{\log Y}.
\]
Under the classical rational abc statement externally checked in [Sutherland's verification report](https://math.mit.edu/~drew/alpoge-anon-claude/further/#AbcConjecture), as used in the [earlier factorial radical-deficit theorem](factorial-radical-deficit-checked-abc.md), we prove
\[
 \limsup_{N\to\infty}\frac{1}{N}
 \#\{N<n\le2N:\ \exists p>n,\ p^r\mid n!+c\}
 \ \le\ \min\{1,K_r L_{c,r}\},
\tag{A1}
\]
where
\[
 K_2=\frac32-\log 2,\qquad
 K_r=\frac{2-\log 3}{r-1}\quad(r\ge3).
\tag{A2}
\]
The right side is understood trivially as 1 if \(L_{c,r}=\infty\). Thus for \(r=2\) the coefficient improves from the unconditional 1 to about \(0.80685\). If \(c\) is squarefree and \(L_{c,2}<(3/2-\log2)^{-1}\), the fixed shifted factorials \(n!+c\) have a positive lower natural density of squarefree rows. More generally for \(r\ge2\), an \(r\)-power-free fixed \(c\) and \(L_{c,r}<1/K_r\) suffice for positive lower natural density of \(r\)-power-free rows. This strengthens the critical sparse-support criterion; it does not establish its hypothesis.

### Improved gap at high logarithmic prime heights

Suppose two actual contacts at the same prime \(p>n+h\) in the dyad satisfy
\(p^r\mid n!+c\) and \(p^r\mid(n+h)!+c\), with \(p\nmid c\), and \(1\le h\le N\). Cancel the unit \(n!\) modulo \(p^r\) to get \(p^r\mid R-1\), where \(R=\prod_{i=1}^{h}(n+i)>1\). Thus unconditionally, putting \(T=\log p\),
\[
              rT\le \log(R-1)< h\log(2N).
\tag{A3}
\]
A second gap restriction uses the highly repeated small-prime support of \(R\), not that of its shifted value. Since \(h!\mid R\), every prime valuation of \(R\) dominates the one in \(h!\), and
\[
 \begin{aligned}
 \log R-\log\operatorname{rad}(R)
 &=\sum_q(v_q(R)-1)_+\log q\\
 &\ge\log h!-\vartheta(h).
 \end{aligned}
\]
Here \(\vartheta(h)=\sum_{q\le h,\ q\ {\rm prime}}\log q\). Stirling's estimate and the elementary prime sum bound give
\[
       \log\operatorname{rad}(R)
       \le h\bigl(\log(2N)-\log h+O(1)\bigr).
\tag{A4}
\]
Apply checked rational abc to the positive pairwise coprime triple \((R-1),1,R\). For any fixed \(\epsilon>0\), set \(\tau=\epsilon/(1+\epsilon)\). Since \(p^r\mid R-1\),
\[
 \begin{aligned}
 (1-\tau)\log R
 &\le \log\operatorname{rad}(R)+\log\operatorname{rad}(R-1)+O_\epsilon(1)\\
 &\le \log\operatorname{rad}(R)+\log(R-1)-(r-1)T+O_\epsilon(1).
 \end{aligned}
\]
Consequently
\[
 (r-1)T\le h\bigl((1+\tau)\log(2N)-\log h+O(1)\bigr)
                    +O_\epsilon(1).
\tag{A5}
\]
This improves the trivial transfer-product bound when \(h\) is sufficiently long at polynomial row-gap scale.

For \(T\ge T_0=N^{1/3}\), put \(a=\log T/\log N\). By (A3), \(\log h/\log N\ge a-o(1)\) uniformly in these \(T,h\), and \(h\ge rN^{1/3}/\log(2N)\to\infty\). Dividing (A5) by \(h\log N\) and combining with (A3) shows that the number \(J_p\) of actual physical depth-\(r\) hits at this prime in the dyad obeys
\[
 J_p\le 1+\frac{N\log N}{T}\bigl(g_\tau(a)+o(1)\bigr),
 \qquad
 g_\tau(a)=\min\left(\frac1r,\frac{1-a+\tau}{r-1}\right).
\tag{A6}
\]
Indeed every consecutive pair has gap at least \(T/[(g_\tau(a)+o(1))\log N]\), and all gaps sum to at most \(N\). For \(J_p\le1\) the inequality holds automatically in the range below. The \(o(1)\) is uniform for fixed \(r,\epsilon,c\). A genuine owner has \(T\le T_1=r^{-1}\log((2N)!+|c|)\), so \(a\le1+O(\log\log N/\log N)\); the chosen fixed \(\tau>0\) makes \(g_\tau\) positive there for large \(N\).

### Summation at the critical logarithmic counting scale

Write \(M(T)=W_{c,r}(\exp T)\), or use the counting function of the proposed larger fixed support. Assume its critical limsup \(L=L_{c,r}\) is finite; for every fixed \(\eta>0\) we have \(M(T)\le(L+\eta)T/(\log T)^2\) for all sufficiently large \(T\). The elementary uniform transfer-degree fibre bound \(J_p=O(N^{2/3})\) gives a negligible contribution from \(T\le T_0=N^{1/3}\):
\[
 O(N^{2/3}M(T_0))=O(N/\log^2N).
\]
For \(T_0<T\le T_1\) the constant-one contribution in (A6) is at most \(M(T_1)=O(N/\log N)=o(N)\). All other contributions normalized by \(N\) are bounded by
\[
 \log N\int_{(T_0,T_1]}
       \frac{g_\tau(\log T/\log N)+o(1)}{T}\,dM(T).
\tag{A7}
\]
The uniform \(o(1)\) contributes \(o(1)\) by the same Stieltjes estimate with \(g_\tau\) replaced by 1.

In detail, let \(w(T)=g_\tau(\log T/\log N)/T\), which is positive and nonincreasing on this range. The Stieltjes summation-by-parts upper bound is
\[
 \int_{(T_0,T_1]}w\,dM
 \le w(T_1)M(T_1)+\int_{T_0}^{T_1}M(T)(-w'(T))\,dT.
\]
The omitted boundary is nonpositive. The upper boundary multiplied by \(\log N\) is \(o(1)\). As \(g_\tau\) is piecewise linear and Lipschitz,
\[
 -w'(T)
 = T^{-2}\left[g_\tau\!\left(\frac{\log T}{\log N}\right)
           - \frac{g_\tau'\!\left(\frac{\log T}{\log N}\right)}{\log N}\right]
\]
almost everywhere. Insert the upper bound on \(M\), multiply by \(\log N\), and substitute \(a=\log T/\log N\). The derivative term tends to zero and (A7) is at most
\[
 (L+\eta)\int_{1/3}^{1} \frac{g_\tau(a)}{a^2}\,da+o(1).
\]
After taking the dyadic limsup, send \(\eta\downarrow0\) and then \(\epsilon\downarrow0\) (hence \(\tau\downarrow0\)). This proves (A1) with the coefficient
\[
 K_r=\int_{1/3}^1
             \min\left(\frac1r,\frac{1-a}{r-1}\right)\frac{da}{a^2}.
\]
For \(r=2\) split at \(a=1/2\): the first integral is \(\tfrac12(3-2)=1/2\), and the second is \(1-\log2\). For \(r\ge3\) the switch \(a=1/r\) is at or below the lower endpoint, and the integral is \((r-1)^{-1}(2-\log3)\). This establishes (A2).

If the coefficient \(K_rL\) is less than one, the uniform dyadic bound leaves a positive fraction of rows without any exterior depth-\(r\) contact. If \(c\) is \(r\)-power-free, for sufficiently large rows all primes at most \(n\) have valuation in \(n!+c\) equal to their valuation in \(c\) (or zero), so no internal \(r\)-th-power obstruction remains. Decomposing an arbitrary prefix into dyadic intervals transfers the bound to positive lower natural density. All statements remain conditional on actual owner support sparsity, and none covers the unrestricted singleton prime family.


### Prime-height bands

The same partial summation, restricted to any fixed band \(u\le a=\log\log p/\log N\le v\), \(1/3\le u<v\le1\), gives a dyadic upper hit density at most
\[
 L_{c,r}\int_u^v
           \min\left(\frac1r,\frac{1-a}{r-1}\right)\frac{da}{a^2}.
\]
The omitted lower boundary remains nonpositive and the upper boundary is \(o(1)\) after normalization, uniformly for \(a\ge1/3\). With finite \(L_{c,r}\), the same estimate on shrinking bands, together with the low-height contribution, shows that owners with \(a\le1/3+o(1)\) or \(a\ge1-o(1)\) hit only \(o(N)\) rows in the dyad. In particular the upper endpoint integral decreases quadratically with \(1-u\) when \(u\ge1/r\). This additional height-band restriction is also conditional on the actual support bound.


## 6. Unconditional improvement by adjacent and iterated contact gaps

One can improve the unconditional coefficient \(2/r\) in the actual-support criterion, using divisibility of **two adjacent consecutive products** and the [Erdős–Selfridge theorem](https://projecteuclid.org/journals/illinois-journal-of-mathematics/volume-19/issue-2/The-product-of-consecutive-integers-is-never-a-power/10.1215/ijm/1256050816.pdf) that a product of at least two consecutive positive integers is not a perfect power. No abc input is needed.

Define on \(0\le\beta\le1\) the continuous functions
\[
 A_0(\beta)=1,\qquad
 A_{j+1}(\beta)=A_j(\beta)+
       \max\{A_j(\beta),1+\beta A_j(\beta)\},\qquad
 g_j(\beta)=A_j(\beta)/2^j
\]
for integers \(j\ge0\), and the constants
\[
                 C_j=\int_{1/3}^{1}\frac{d\beta}{\beta^2g_j(\beta)} .
 \tag{12}
\]
Each \(g_j\) is nondecreasing in \(\beta\), piecewise polynomial and Lipschitz for fixed \(j\); the sequence is nondecreasing in \(j\) and \(1\le g_j\le2\). Thus \(C_*=\inf_{j\ge0} C_j\) exists. The following sharper implication holds for the same true exterior support \(W_{c,r}\) and critical limsup \(L_{c,r}\) of the preceding sections:
\[
 \limsup_{X\to\infty}\frac{\#\{X\le n<2X:
            \exists p>n,\ p^r\mid n!+c\}}{X}
             \le \min(1,C_*L_{c,r}/r).
 \tag{13}
\]
The same upper natural density bound holds for exterior depth-\(r\) contacts. For \(r\)-power-free fixed \(c\), these are precisely the possible depth-\(r\) obstructions on sufficiently large rows, so the complementary \(r\)-power-free rows have lower natural density at least \(\max(0,1-C_* L_{c,r}/r)\).

In particular \(g_1(\beta)=1+\beta/2\), and
\[
 C_1=2-\tfrac12\log(7/3),\qquad
 C_1/2=1-\tfrac14\log(7/3)<0.789 .
\]
Taking more levels gives a strictly stronger bound: the exact finite arithmetic certificate below gives \(C_8/2<0.77234\). Thus, without any abc input, for the squarefree case it would already suffice to know \(L_c<1/0.77234\) to obtain positive squarefree density. This is again an implication from the actual support count, not an unconditional upper bound on that count.

### Two adjacent blocks of actual contacts

Fix a prime \(p>n_2\) with three true depth-\(r\) contacts \(n_0<n_1<n_2\) in \(X\le n<2X\). They need not be successive contacts. Let
\[
 h=n_1-n_0,\quad k=n_2-n_1,\qquad
 R=\prod_{n_0<i\le n_1}i,\qquad S=\prod_{n_1<i\le n_2}i.
\]
Both \(R,S\equiv1\bmod p^r\) by cancelling the unit factorial at the start of each interval (and \(p\nmid c\) at these exterior contacts). In particular \(p\nmid G=\gcd(R,S)\). Also \(R\ne S\), for if they were equal their concatenated product \(RS=R^2\) would be a square product of \(h+k\ge2\) consecutive positive integers, contrary to the Erdős–Selfridge theorem. Therefore \(p^r\mid(R-S)/G\ne0\).

Each consecutive product of \(b\) positive integers is divisible by \(b!\), by the usual binomial coefficient identity. Consequently \(G\) is divisible by \(\min(h,k)!\). Taking absolute values and logarithms gives
\[
          r\log p\ \le\
       \max(h,k)\log(2X)-\log(\min(h,k)!).
 \tag{14}
\]
The subtraction of this actual common factorial height is essential.

As in the preceding sections write \(u=\log p\) and restrict for the large-prime contribution to \(u_0=X^{1/3}<u\le U=r^{-1}\log((\lfloor2X\rfloor)!+|c|)\). Put
\[
             a=\frac{r u}{\log(2X)},\qquad
             \tau=\frac{\log a-1}{\log(2X)}.
\]
Every gap between two true contacts is at least \(a\) by the single transfer-product bound (A3), which is unconditional. In this prime-height range \(a\to\infty\) uniformly and \(0\le \tau<1\) for large \(X\) (indeed \(a\le2X+o(1)\)). The elementary inequality \(\log(b!)\ge b\log b-b\) for integers \(b\ge1\), applied to \(b=\min(h,k)\ge a\), gives from (14)
\[
             \max(h,k)/a\ \ge\ 1+\tau\,\min(h,k)/a .
 \tag{15}
\]
Thus the relation holds for *any two adjacent blocks* of consecutive physical contact gaps, of arbitrary positive lengths, since their endpoints are true contacts.

### Hierarchical spacing

List all the true contacts at this prime in increasing order, and regard their adjacent gaps as a sequence. By induction on fixed \(j\), every block of \(2^j\) consecutive gaps has total length at least \(a A_j(\tau)\). At \(j=0\) this is the single-gap bound \(h\ge a\). If the two halves of a block have normalized lengths \(x,y\), they are each at least \(A_j(\tau)\). By (15), their sum is at least
\[
   \min(x,y)+\max\{\min(x,y),1+\tau\min(x,y)\}
                           \ge A_{j+1}(\tau).
\]
This proves the induction. In particular partitioning the contact gaps into disjoint blocks of \(2^j\) consecutive gaps gives the fixed-prime count
\[
               J_p\le 2^j+\frac{X\log(2X)}{r u g_j(\tau)} .
 \tag{16}
\]
The additive term accounts for the initial row and the final incomplete block. Here and below \(j\) is fixed as \(X\) tends to infinity, so the additive constant is harmless.

For completeness, the recurrence \(A_{j+1}\ge2 A_j\) yields \(g_{j+1}\ge g_j\). Also \(A_{j+1}\le2 A_j+1\) for \(0\le\beta\le1\), giving \(A_j\le2^{j+1}-1\) and hence \(g_j<2\). Monotonicity in \(\beta\) and fixed-\(j\) Lipschitz bounds follow directly by induction under the maximum of these finitely many polynomial branches. Thus the stated properties of \(C_*\) follow by dominated convergence; we do not need uniform derivative bounds in \(j\).

### Partial summation with the improved weight

Assume \(L=L_{c,r}<\infty\); otherwise (13) is trivial. The primes \(u\le u_0=X^{1/3}\) account for \(o(X)\) rows by the ordinary fibre estimate, exactly as in (5). The additive \(2^j\) terms in (16) sum to \(O_j(W_{c,r}(e^U))=o(X)\) for fixed \(j\). Let \(M(u)=W_{c,r}(e^u)\) and define
\[
           w_j(u)=\frac{1}{u g_j(\tau(u))}.
\]
This is positive and nonincreasing. With \(g'_j\) interpreted almost everywhere,
\[
       -w'_j(u)=\frac{1}{u^2 g_j(\tau)}
            +\frac{g_j'(\tau)}{u^2\log(2X)g_j(\tau)^2}.
\]
Stieltjes partial summation, dropping the nonpositive lower boundary, bounds \(\int_{(u_0,U]}w_j\,dM\) by
\[
                  w_j(U)M(U)+
               \int_{u_0}^U M(u)(-w'_j(u))\,du .
\]
The upper boundary is \(O((\log U)^{-2})\). For every fixed \(\varepsilon>0\), \(M(u)\le(L+\varepsilon)u/(\log u)^2\) throughout this range for all large \(X\). As \(g'_j\) is bounded for fixed \(j\), its term in the integral is \(O_{j,L,\varepsilon}((\log X)^{-2})\), negligible after multiplication by \(\log(2X)\) in (16). For the main term set \(\beta=\log u/\log X\). The interval for \(\beta\) has endpoints \(1/3,1+o(1)\), and
\[
     \tau(u)=\frac{\log u-\log\log(2X)+\log r-1}{\log(2X)}
                          =\beta+o(1)
\]
uniformly. It follows by continuity and boundedness that the contribution of the spacing terms in (16), divided by \(X\), is at most
\[
 \frac{L+\varepsilon}{r}
     \frac{\log(2X)}{\log X}
        \int_{1/3}^{\,1+o(1)}
                \frac{d\beta}{\beta^2g_j(\tau(u))}
     +o(1)
                  =\frac{(L+\varepsilon)C_j}{r}+o(1).
\]
Taking the dyadic limsup and then \(\varepsilon\downarrow0\) proves (13) with \(C_j\) for every fixed \(j\). Taking their infimum gives \(C_*\). As previously, uniform dyadic bounds transfer to natural density by summing dyadic intervals.

### An exact numerical certificate

The formula for \(C_1\) follows by splitting
\[
 \frac1{\beta^2(1+\beta/2)}
       =\frac1{\beta^2}-\frac1{2\beta}
                         +\frac1{4(1+\beta/2)}
\]
and integrating over \([1/3,1]\).

For a stronger finite bound on \(C_*\), the integrand in (12) is nonincreasing, since \(g_j\) is positive and nondecreasing. Its left Riemann sum on the uniform subdivision with \(N_0\) cells gives a rigorous upper bound; rounding each rational summand **up** to the next multiple of \(1/Q_0\) preserves this. The following exact integer arithmetic certifies \(C_8/2<0.77234\) with \(N_0=8192,Q_0=10^9\). At cell \(i\) the left endpoint is \(\beta=(N_0+2i)/(3N_0)=b/d\); the recurrence represents \(A_j=a/e\) and computes the integrand rationally as \(d^2e\,2^j/(b^2a)\).

~~~javascript
const N0=8192n, d=3n*N0, Q0=10n**9n, j=8;
let sum=0n;
for(let i=0n;i<N0;i++){
  const b=N0+2n*i;
  let a=1n,e=1n;
  for(let k=0;k<j;k++){
    const u=d*a,v=d*e+b*a;
    a=u+(u>v?u:v);
    e*=d;
  }
  const num=Q0*d*d*e*(1n<<BigInt(j)),den=b*b*a;
  sum+=(num+den-1n)/den;
}
// Half the upper left sum is sum/(3*N0*Q0).
if(sum!==18980881213354n) throw Error("unexpected sum");
if(sum*100000n>=77234n*(3n*N0*Q0)) throw Error("not below .77234");
~~~

No numerical claim about the exact limiting value of \(C_*\) is required or made. This hierarchy gives a uniform improvement of the actual exterior support density criterion solely from true prime-power contacts and consecutive-product arithmetic; it does not bound the support function itself or establish squarefree infinitude.

## 7. Combined adjacent-block and abc spacing coefficient

The consecutive-product comparison in the preceding section and the individual-gap radical estimate (A5) can be combined on the *same adjacent pair*, rather than taking the weaker minimum of the two independent occupancy estimates. This gives a further conditional improvement to the critical constant.

Continue with \(r\ge2\), \(X\le n<2X\), \(T=\log p\ge X^{1/3}\), \(v=\log X\), \(a=\log T/v\), and fixed \(\tau>0\) in the abc input. For convenience define
\[
 b_\tau(a)=\max\left(r,\frac{r-1}{1-a+\tau}\right).
\]
By (A3)–(A5), every gap between consecutive actual depth-\(r\) contacts at this prime has
\[
                  h\ge (b_\tau(a)-o(1))T/v ,
\tag{C1}
\]
uniformly over the relevant heights \(a\le1+O(\log v/v)\), since \(\tau>0\) is fixed. The same bound holds for the next gap \(k\).

As in the unconditional adjacent-gap argument, the two corresponding products \(R_1,R_2\) of consecutive integers both equal \(1\) modulo \(p^r\). They are distinct by Erdős–Selfridge, since equality would make their combined consecutive product a perfect square. Their difference is divisible by \(p^r\) and by \(\min(h,k)!\), and the latter is coprime to \(p\) (physical rows remain strictly below the prime). Consequently
\[
 rT+\log(\min(h,k)!)\le \log|R_1-R_2|
                    \le \max(h,k)\log(2X).
\]
Using \(\log\min(h,k)\ge\log T-\log v+O_r(1)\) by the trivial individual bound, Stirling gives
\[
 \max(h,k)\ge (r-o(1))T/v
                    +(a-o(1))\min(h,k).
\tag{C2}
\]
The errors in this last expression have constants independent of the particular gaps. The coefficient \(a-o(1)\) is positive for large \(X\) since \(a\ge1/3\). Apply (C1) to the minimum gap on the right of (C2); since \(b_\tau\) is uniformly bounded for fixed \(\tau\), it follows that the sum of any two adjacent gaps is at least
\[
                   (r+(1+a)b_\tau(a)-o(1))\,T/v .
\tag{C3}
\]
Pair the consecutive actual gaps disjointly. Their total span is at most \(X\), and if \(J_p\) is the number of actual contacts there are \(\lfloor(J_p-1)/2\rfloor\) pairs. Hence we obtain the uniform occupancy bound
\[
 J_p\le 2+\frac{Xv}{T}\bigl(G_{r,\tau}(a)+o(1)\bigr),\qquad
 G_{r,\tau}(a)=\frac{2}{r+(1+a)b_\tau(a)} .
\tag{C4}
\]
The additive constant two is harmless both for the pointwise critical support result and the logarithmic averages below. The weight \(G_{r,\tau}(a)\) is positive, nonincreasing and Lipschitz on the relevant range for fixed \(\tau\), so the same partial summation in Section 5 applies. First take the dyadic limsup, then send the fixed \(\tau\downarrow0\). We obtain
\[
 \limsup_{X\to\infty}
 \frac{\#\{X<n\le2X:\exists p>n,\ p^r\mid n!+c\}}{X}
 \le\min(1,K_r^* L_{c,r}),
\quad
 K_r^*=\int_{1/3}^{1}\frac{2\,da}
  {a^2\{r+(1+a)\max(r,(r-1)/(1-a))\}} .
\tag{C5}
\]
Uniform dyad decomposition gives the same upper bound on the bad natural-density limsup for \(r\)-power-free \(c\), with the same conditional meaning as Section 5.

The new conditional constant has explicit values:
\[
 K_2^*=\frac76+\frac14\log\frac57-\frac49\log\frac52,
\qquad
 K_r^*=\frac4{2r-1}
       -\frac{2(2r-2)}{(2r-1)^2}
                \log\frac{6r-4}{2r-2}\quad(r\ge3).
\tag{C6}
\]
For the evaluation, the switch between the two choices of \(b(a)\) is at \(a=1/r\). For \(r=2\), the integrand is \(1/[a^2(2+a)]\) on \([1/3,1/2]\), with antiderivative \(-1/(2a)+(1/4)\log((a+2)/a)\). On \([1/2,1]\) the integrand is \(2(1-a)/[a^2(3-a)]\). For \(r\ge3\) this same latter pattern with \(3\) replaced by \(A=2r-1\) holds on the full range; its antiderivative is
\[
 -\frac2{Aa}-\frac{2(A-1)}{A^2}\log\frac{a}{A-a}.
\]
These yield (C6). In particular \(K_2^*\) is about \(0.675\), giving a conditional positive lower density of fixed squarefree factorial rows if \(L_{c,2}<1/K_2^*\) (about \(1.48\)). This improves the previous abc-only coefficient \(3/2-\log2\) and the unconditional adjacent-block coefficient. No sparsity estimate for the actual support is established.

For comparison with the dyadic block hierarchy, the abc initial lower bound \(b(a)\) and the first pair yield lower bound \(A_1=r+(1+a)b(a)\) on the normalized two-gap sum. This is already at least the hierarchy's stabilization threshold \(r/(1-a)\): when \(a\ge1/r\), subtracting that threshold gives \(((r-1)-a)/(1-a)\ge0\); when \(a\le1/r\le1/2\), the assertion is \((2+a)(1-a)\ge1\). Further dyadic grouping therefore gives no additional gain in this combined conditional argument.

## 8. Weighted-liminf support condition sufficient for infinitely many good rows

The pointwise limsup condition on \(W_{c,r}(Y)\) can be replaced by a weaker averaged support condition, at the cost of a conclusion about upper, rather than lower, natural density of the good rows.

Fix \(r\ge2\) and an \(r\)-power-free nonzero integer \(c\). Use the same set \({\cal W}_{c,r}\) of actual exterior depth-\(r\) owner primes, and omit the finitely many primes with \(\log\log p\le1\) from the following weighted sum. Put
\[
 L^{\rm av}_{c,r}
 =\liminf_{Y\to\infty}
   \frac{ \displaystyle\sum_{\substack{p\in{\cal W}_{c,r},\ p\le Y\\
                              \log\log p>1}}
                     \frac{\log\log p}{\log p}}
        {\log\log\log Y}.
\tag{B1}
\]
The same theorem holds if a larger fixed support set is used in place of \({\cal W}_{c,r}\). There is no estimate for (B1) supplied here.

Let \(K_r^{\rm uncond}=C_*/r\) denote the limiting unconditional adjacent-block hierarchy coefficient in Section 6, and \(K_r^*\) the combined conditional coefficient (C5). The upper natural density of \(r\)-power-free \(n!+c\) is at least
\[
              \max(0,1-K_r^{\rm uncond} L^{\rm av}_{c,r})
\tag{B2}
\]
unconditionally; with the named checked rational abc input of Section 5 this improves to
\[
              \max(0,1-K_r^* L^{\rm av}_{c,r}).
\tag{B3}
\]
Thus the conditions \(L^{\rm av}_{c,r}<1/K_r^{\rm uncond}\) unconditionally, or \(L^{\rm av}_{c,r}<1/K_r^*\) under that input, suffice for infinitely many good rows, even if the weighted support series itself diverges. The stronger upper bound on the **upper** density of bad rows in preceding sections required a pointwise limsup hypothesis; we do not draw that conclusion under (B1).

For comparison, a bound \(W_{c,r}(Y)\le C\log Y/(\log\log Y)^2\) for all large \(Y\) implies \(L^{\rm av}_{c,r}\le C\) by partial summation. The same leading constant occurs for the averaged criterion, but (B1) allows highly oscillatory support growth.

### Proof by averaging over the logarithmic row scale

Write \(u_p=\log\log p\), \(\omega_p=u_p e^{-u_p}\) (so \(\omega_p=\log\log p/\log p\)), and
\[
 \Omega(U)=\sum_{\substack{p\in{\cal W}_{c,r}\\1<u_p\le U}}\omega_p .
\]
Then \(L^{\rm av}_{c,r}=\liminf \Omega(U)/\log U\). If this is infinite the claimed lower bounds are trivial. Otherwise take a sequence \(V\to\infty\) realizing the liminf, writing \(C_{\rm av}=L^{\rm av}_{c,r}\); along this sequence
\(\Omega(V)\le(C_{\rm av}+o(1))\log V\).

Let \(v\) be a real variable and put \(X=\exp v\). Count exterior depth-\(r\) contacts in the real dyad \(X<n\le2X\), normalized by its length \(X\). We average over
\[
 \mathcal I_V=[v_0,v_1],\quad
 v_0=\exp(\sqrt{\log V}),\qquad v_1=V/2
\]
with measure \(dv/v\). Its total measure is \(\mathcal L_V=\log(v_1/v_0)=(1+o(1))\log V\). All row counts at real endpoints can be replaced by counts at neighboring integer endpoints with normalized error \(O(1/X)\), uniform here.

The elementary fibre estimate and the spacing calculation from Section 2 apply with the same cutoff \(T_0=X^{1/3}=\exp(v/3)\) in \(T=\log p\). The largest possible actual \(T\) in the dyad is at most a fixed constant times \(X\log X/r\), so every possible high owner obeys \(u_p\le v+\log v+C_r\) for some fixed \(C_r\). In our averaging interval this is below \(V\) for large \(V\).

**Low-height contribution.** The uniform fibre estimate \(O(X^{2/3})\) gives a normalized upper bound of \(O(e^{-v/3}M(e^{v/3}))\), where \(M(T)=W_{c,r}(\exp T)\). Since \(u e^{-u}\) decreases for \(u>1\),
\[
 M(e^w)\le O(1)+\frac{e^w}{w}\Omega(V)
 \qquad(1<w\le V).
\]
Indeed each counted prime with \(1<u_p\le w\) has weight at least \(w e^{-w}\), and the excluded small-prime set is finite. Apply this at \(w=v/3\) to see that the low contribution is bounded by
\[
 O(e^{-v/3}+\Omega(V)/v)=o(1)
\]
uniformly on \(\mathcal I_V\), since \(v\ge v_0\gg\log V\).

**High-height spacing.** Without abc use any fixed finite-depth adjacent-block hierarchy from the earlier section, with spacing kernel \(g(a)=1/(r g_j(a))\) for a fixed hierarchy depth \(j\) (and later let the hierarchy depth increase). With checked abc use the combined kernel \(g(a)=G_{r,\tau}(a)\) of (C4), for fixed \(\tau>0\). In both cases there is a fixed constant \(C_0\) (depending on the chosen finite hierarchy depth or absolute in the paired conditional case) such that the normalized contribution of each high owner is at most
\[
 C_0 e^{-v}+v e^{-u_p}\bigl(g(u_p/v)+o(1)\bigr),
 \qquad v/3<u_p\le v+\log v+C_r .
\tag{B4}
\]
The error is uniform for \(v\to\infty\) with fixed \(r,\tau,c\). Multiple contacts of a prime are included in (B4), and summing over different primes overcounts rather than undercounts nonsquarefree rows.

The integrated contribution of the additive \(C_0 e^{-v}\) terms in (B4) is \(o(\mathcal L_V)\). To see this, enlarge the integration for each fixed prime to all \(v\in\mathcal I_V\) with \(u_p\le v+\log v+C_r\). For \(u_p\) sufficiently large let \(b>0\) solve \(b+\log b+C_r=u_p\), so such \(v\) are at least \(b\). Then
\[
 \int_{v\ge b}\frac{e^{-v}}v\,dv\le e^{-b}/b=e^{C_r-u_p}.
\]
The bounded set of smaller \(u_p\) causes no problem. Summing over \(u_p\le V\) shows that the integrated additive contribution is \(O(1+\sum_{1<u_p\le V}e^{-u_p})=o(\log V)\): for any fixed \(U_0>1\), the part below \(U_0\) is finite and the part above it is at most \(\Omega(V)/U_0\); divide by \(\log V\) and let \(U_0\to\infty\).

For the main spacing terms, interchange the finite sums and the integrals. A prime counted in (B4) has \(v\le3u_p\) and \(v\ge u_p-O(\log u_p)\) (use \(v\le3u_p\) in the upper condition). It also has \(u_p>v_0/3\to\infty\). Its integrated contribution is therefore at most
\[
 \begin{aligned}
 e^{-u_p}\int_{u_p-O(\log u_p)}^{3u_p}g(u_p/v)\,dv
 &=\omega_p
    \int_{1/3}^{\,1+O(\log u_p/u_p)}
                         g(a)a^{-2}\, da\\
 &\le \omega_p\left(\int_{1/3}^{1}g(a)a^{-2}\,da+o(1)\right).
 \end{aligned}
\tag{B5}
\]
Here the extra range above 1 is \(o(1)\) uniformly over the actual primes in the sum, and \(g\) is bounded and nonnegative there (fixed \(\tau>0\) in the abc case). The same calculation with \(g\equiv1\) bounds the integrated uniform-error contribution in (B4) by \(o(\Omega(V))\). Thus, after dividing by \(\mathcal L_V\), the mean dyadic bad-row fraction is at most
\[
 (C_{\rm av}+o(1))\int_{1/3}^{1}g(a)a^{-2}\,da+o(1).
\tag{B6}
\]
Internal primes do not matter for sufficiently large rows because \(c\) is \(r\)-power-free, as before.

In the unconditional case take the finite hierarchy depth \(j\) to infinity after the liminf subsequence; its integral decreases to \(K_r^{\rm uncond}\) by bounded convergence on \([1/3,1]\). In the conditional case send \(\tau\downarrow0\) after taking the liminf subsequence; the integral then tends to \(K_r^*\) by (C5)–(C6).

### From averaged dyads to upper natural density

Equation (B6) directly yields infinitely many dyads with a positive good-row fraction when its limiting upper bound is below one. One can also transfer its full coefficient to the upper natural density of good rows, not just half that coefficient.

For real \(x>0\), let \(A(x)=x^{-1}\#\{1\le n\le x:n!+c\text{ not }r\text{-power-free}\}\). Let \(D(v)\) be the bad-row fraction of the dyad \((e^v,2e^v]\), normalized by \(e^v\). Then exactly
\[
                    2A(2e^v)=A(e^v)+D(v).
\]
Since \(0\le A(x)\le1\), replacing \(v\) by \(v+\log2\) changes the integral of \(A(e^v)\) over \(\mathcal I_V\) with measure \(dv/v\) by \(O(1/v_0)\): the endpoint changes cost \(O(1/v_0)\), and on the common interval the shifted weight differs by \(O(v^{-2})\). Integrating the exact identity therefore shows that the integral averages of \(A(e^v)\) and \(D(v)\) differ by \(O(1/(v_0\mathcal L_V))=o(1)\). By (B6) there are arbitrarily large prefixes with bad fraction at most \(C_{\rm av}K_r^{\rm uncond}+o(1)\), or \(C_{\rm av}K_r^*+o(1)\) under the abc input and a diagonal choice of the finite hierarchy depth or of \(\tau\). This proves (B2) and (B3).

No assertion is made about the lower natural density without the stronger pointwise support condition. In particular the theorem does not claim an upper bound on the actual square-owner support or itself solve the fixed-shift problem.

## 9. Additive-combinatorial improvement of high-height contact packing

The adjacent-product inequality (15) constrains every three contacts, not just successive ones. At the upper end of the logarithmic prime-height scale, this gives a genuine approximate-arithmetic-progression obstruction. It improves the unconditional hierarchy coefficient strictly and, more importantly, forces the normalized contact density to tend to zero when the logarithmic height tends to the top of the scale but still allows many possible contacts. No abc input is used.

Write \(r_3(N)\) for the largest size of a subset of \(\{1,\ldots,N\}\) containing no nonconstant three-term arithmetic progression. We use [Kelley–Meka's theorem](https://arxiv.org/abs/2302.05537), or just Roth's theorem for the qualitative conclusion, and optionally the sharper quantitative bound in [Raghavan, *Improved Bounds for 3-Progressions*, Theorem 1.4](https://arxiv.org/abs/2603.27045v3).

As in section 6, at a fixed exterior owner prime let
\[
 u=\log p,\quad a=\frac{ru}{\log(2X)},\quad
 \tau=\frac{\log a-1}{\log(2X)},\quad S=X/a .
\]
We consider the range \(X^{1/3}<u\le r^{-1}\log((\lfloor2X\rfloor)!+|c|)\), so \(0<\tau<1\) for large \(X\). Every two actual depth-\(r\) contact indices are at distance at least \(a\). For normalized indices \(t_i=n_i/a\), their pairwise distance is thus at least one. Moreover, for **any** three actual contacts \(t_1<t_2<t_3\), (15) gives
\[
 |t_3-2t_2+t_1|
 \ \ge\ 1-(1-\tau)\min(t_2-t_1,t_3-t_2).
 \tag{D1}
\]

### The local progression-free set

Take any window of normalized length \(m\), where \(m>0\) and \((1-\tau)m\le1\). The smaller gap in any triple in the window is at most \(m/2\), so the absolute expression on the left of (D1) is at least \(1/2\). Translate the window to start at zero and map each normalized contact \(t\) to its mesh index \(\lfloor5t\rfloor\). This is injective because distinct points are at distance at least one. If three resulting integers formed a nonconstant arithmetic progression, then
\[
 |5t_3-10t_2+5t_1|<2,
\]
since each rounding error belongs to \([0,1)\). This contradicts (D1). Thus the window contains at most \(r_3(\lceil5m\rceil+1)\) true contacts.

Covering the row interval by such windows gives the exact occupancy inequality
\[
 J_p\le\left(\frac Sm+1\right)r_3(\lceil5m\rceil+1).
 \tag{D2}
\]
In particular take \(m=\min(S,(1-\tau)^{-1})\) when \(S\ge1\). If both \(S\) and \((1-\tau)^{-1}\) tend to infinity, (D2) gives
\[
                              J_p=o(S).
 \tag{D3}
\]
This is a qualitative improvement over every fixed level of the preceding hierarchy (whose normalized gap factor is at most two). It is not an exclusion of a single contact when \(S=O(1)\).

For example, using Raghavan's bound, (D2) gives for \(m\) sufficiently large
\[
 J_p\ll S\exp\!\left(-c_0\frac{(\log m)^{1/6}}{(\log\log m)^{1/6}}\right)
 \quad\text{with }m=\min(S,(1-\tau)^{-1}),
 \tag{D4}
\]
where \(c_0>0\) is absolute. Kelley–Meka instead gives a (weaker but sufficient) bound of the form \(S\exp(-c_1(\log m)^{\nu})\) for some absolute \(c_1,\nu>0\).

### Strictly improved support coefficient, and its endpoint behavior

For \(1/3\le\beta<1\) define
\[
 R(\beta)=\inf_{m\in\mathbb N,\ (1-\beta)m\le1}
                   \frac{r_3(5m+1)}m,
 \qquad
 G(\beta)=\min\left\{\frac1{g_\infty(\beta)},R(\beta)\right\},
 \tag{D5}
\]
where \(g_\infty=\lim_{j\to\infty}g_j\) from section 6. Boundary values at the countably many thresholds \(1-1/m\) have no effect on integrals. The function \(R\) is nonincreasing and tends to zero as \(\beta\uparrow1\), by Roth's theorem. Since \(g_\infty\le2\), the new kernel is strictly smaller than \(1/g_\infty\) on an entire nonempty upper interval. Consequently the unconditional coefficient
\[
                   K_r^{AP}=\frac1r\int_{1/3}^1
                                    \frac{G(\beta)}{\beta^2}\,d\beta
 \tag{D6}
\]
is strictly below \(C_*/r\) from section 6.

Here are the summation details, to handle the jumps in \(R\) and the additive term in (D2). For fixed integers \(j,M\), take the minimum of the hierarchy bound and (D2) over the admissible integer \(m\le M\). With
\[
 G_{j,M}(\tau)=\min\left\{1/g_j(\tau),
       \min_{1\le m\le M,\ (1-\tau)m\le1}r_3(5m+1)/m\right\}
\]
this gives \(J_p\le O_{j,M}(1)+S G_{j,M}(\tau)\), uniformly in the prime. The function \(G_{j,M}\) is nonincreasing, between zero and one, with only finitely many jumps. Its additive constant is fixed during each limiting argument. Thus under the finite critical support limsup in section 6 the sum of these additive terms over all owners is \(o(X)\), just as before.

To see the leading integral, put \(H(u)=G_{j,M}(\tau(u))\). For the decreasing Stieltjes weight \(w(u)=H(u)/u\),
\[
                       -dw=\frac{H(u)}{u^2}\,du+
                                       \frac1u(-dH).
\]
The total variation of \(H\) is at most one. At simultaneous jumps one may use the left limit of the decreasing weight as an upper bound; the same summation-by-parts upper estimate holds with the counting function evaluated at the jump. With \(W_{c,r}(e^u)\le(L_{c,r}+\epsilon)u/(\log u)^2\), the contribution of the second term to summation by parts is \(O((L_{c,r}+\epsilon)/(\log u_0)^2)\), where \(u_0=X^{1/3}\). It is negligible after multiplying by \(\log(2X)\). The terminal term is negligible as in (6). In the leading term use \(\beta=\log u/\log X\) and \(\tau=\beta+o(1)\) uniformly. Bounded convergence away from the finitely many discontinuities gives the normalized upper bound
\[
             \frac{L_{c,r}+\epsilon}{r}
               \int_{1/3}^1 G_{j,M}(\beta)\beta^{-2}\,d\beta+o(1).
\]
First take the dyadic limsup, then send \(\epsilon\downarrow0\) and the fixed cutoffs \(j,M\to\infty\). Dominated convergence gives (D6). The upper natural density of bad rows therefore is at most \(\min(1,K_r^{AP}L_{c,r})\), with the same eventual internal-prime interpretation for \(r\)-power-free shifts. The weighted-liminf argument of section 8 works with the exact weight \(G_{j,M}(\tau(v))/r\), rather than assuming a uniform approximation across its jumps. In the per-prime substitution \(v=u_p/\beta\), the error \(\tau(v)-u_p/v=O(\log u_p/u_p)\) is uniform over the permitted interval. Remove neighborhoods of this order around the finitely many jump thresholds; their bounded integrands contribute \(o(1)\), and elsewhere piecewise continuity gives the desired comparison. Thus it works with each bounded finite kernel \(G_{j,M}/r\) and then the same limit, so its lower bound on the **upper** natural density of good rows likewise improves to \(\max(0,1-K_r^{AP}L_{c,r}^{\rm av})\).

There is a sharper qualitative high-band statement. On a fixed logarithmic-height band \(1-\delta\le\beta\le1\), the contribution to the critical support density coefficient is at most
\[
 \frac1r\int_{1-\delta}^1 \frac{G(\beta)}{\beta^2}\,d\beta
   =o_r(\delta)\qquad (\delta\downarrow0).
\]
This is in contrast to the \(O(\delta)\) bound supplied by a bounded hierarchy factor. With Raghavan's theorem, taking \(m\) of order \((1-\beta)^{-1}\) in (D5) yields the quantitative bound
\[
 \ll_r \delta\exp\!\left(
      -c_2\frac{(\log(1/\delta))^{1/6}}
                    {(\log\log(1/\delta))^{1/6}}\right).
\]
The statement concerns the actual logarithmic-height band contribution under the same finite critical support hypothesis. It does not assert that the actual support satisfies that hypothesis, and no numerical improvement of the certified 0.77234 threshold is claimed without an explicit numerical progression bound.

These arguments impose a new unconditional sparsity on multiple actual contacts of a true exterior prime owner. They do not eliminate a prime that occurs in just one row or establish fixed-shift squarefree infinitude. The normalized rounding and the distinction between the local occupancy and additive endpoint term were independently audited.


## 10. Global disjoint-gap separation on density-one rows

A different use of actual prime factors of consecutive-product blocks substantially strengthens the support criterion. The argument requires the classical unconditional prime number theorem in almost all short intervals, but no abc input. The improvement applies to both the pointwise and weighted-liminf actual-support hypotheses.

With the notation of Sections 4 and 8, put
\[
 K_r^{\rm priv}=\frac{2-\log 3}{r}.
\]
For every fixed integer \(r\geq2\) and fixed nonzero integer \(c\), the upper dyadic bad-row fraction from genuine exterior depth-\(r\) contacts is at most \(\min(1,K_r^{\rm priv}L_{c,r})\). If \(c\) is \(r\)-power-free, the same holds for their upper natural density, so the lower natural density of genuinely \(r\)-power-free shifted-factorial rows is at least \(\max(0,1-K_r^{\rm priv}L_{c,r})\). The weaker weighted hypothesis (B1) yields the lower bound \(\max(0,1-K_r^{\rm priv}L^{\rm av}_{c,r})\) for their **upper** natural density. In particular, for squares,
\[
 K_2^{\rm priv}=0.4506938556\ldots,
 \qquad L_{c,2}<\frac{2}{2-\log3}=2.218801\ldots
\]
suffices for positive lower density (with \(L^{\rm av}\) in place of \(L\), for infinitely many good rows). No actual support bound is asserted.

### A common deletion of exceptional rows

Let \(X\to\infty\), \(H=\lfloor X^{1/4}\rfloor\), and call an integer \(n\in[X,2X]\) good if there exists a prime \(q\) with \(n-H<q\le n\). By Zaccagnini, *Primes in almost all short intervals*, Acta Arithmetica 84 (1998), 225–244, [Theorem and immediate integer-start consequence, pp. 225–226](https://bibliotekanauki.pl/articles/1390756.pdf), the number of nongood integers is \(o(X)\): for integer endpoints \(n\in[X,2X]\), all but \(o(X)\) have
\[
 \pi(n)-\pi(n-H)\sim H/\log n.
\]
The theorem explicitly covers the entire range \(X^{1/6-\epsilon(X)}\le H\le X\) with \(\epsilon(X)\ge0\) tending to zero, so the chosen integer \(H\) is inside it. This is a **backward** interval, fitting the right endpoint of every actual consecutive product below. We discard the same \(o(X)\) bad physical rows once, independently of the owner prime or how many owners it has.

Fix a prime \(p\) with \(u=\log p\ge X^{1/3}\) and list its good actual depth-\(r\) contact rows \(n_0<\cdots<n_m\) in the dyad, all less than \(p\). For each \(1\le i\le m\), put
\[
 h_i=n_i-n_{i-1},\qquad R_i=\prod_{n_{i-1}<j\le n_i}j.
\]
For sufficiently large rows \(p\nmid c\); cancelling the initial factorial modulo \(p^r\) proves \(R_i\equiv1\pmod{p^r}\). Hence
\[
 h_i\ge a:=\frac{ru}{\log(2X)}\gg_r \frac{X^{1/3}}{\log X}>H.
\]
Choose a prime \(q_i\in(n_i-H,n_i]\) guaranteed by the retained good right endpoint. It lies inside the block \(R_i\), exceeds \(n_{i-1}\ge X\), and has exactly one multiple among all the integers in \((X,2X]\), namely itself. Thus \(q_i\) divides \(R_i\) exactly once and divides no \(R_j\) with \(j\ne i\). In particular these disjoint block products are **pairwise distinct**, not just adjacent products. This property also gives multiplicative independence, though only distinctness will be needed.

For any distinct indices \(i,j\), the nonzero integer \((R_i-R_j)/\gcd(R_i,R_j)\) is divisible by \(p^r\), because \(p\) divides neither block product. The gcd is divisible by \(\min(h_i,h_j)!\). Therefore
\[
 ru\le\max(h_i,h_j)\log(2X)-\log(\min(h_i,h_j)!).
\]
Writing \(x_i=h_i/a\) and \(\tau=(\log a-1)/\log(2X)\), Stirling's elementary lower bound implies
\[
 \max(x_i,x_j)\ge1+\tau\min(x_i,x_j)\qquad(i\ne j).
 \tag{E1}
\]
Here \(0<\tau<1\) uniformly for large \(X\) throughout the possible logarithmic heights, since an actual owner satisfies \(ru\le\log((\lfloor2X\rfloor)!+|c|)\), which bounds \(a\le2X+o(1)\).

### Uniform counting of short gaps

Fix \(0<\delta<1/4\), \(0<\eta<1/3\), and put \(\tau'=\min(\tau,1-\eta)\). Inequality (E1) remains true with \(\tau'\). Whenever two distinct gaps both have normalized lengths at most
\[
 T=\frac{1-\delta}{1-\tau'},
\]
their difference in absolute value is at least
\[
 1-(1-\tau')\min(x_i,x_j)\ge\delta.
\]
Their normalized lengths lie in \([1,T]\), so there are at most \(1+T/\delta\le1+(1-\delta)/(\eta\delta)\) such short gaps. All the remaining gaps are larger than \(T\). Since \(\sum_i x_i\le X/a=:S\), their number is at most \(S/T\). Including the first contact (or none if there is no contact), the number \(J_p^{\rm good}\) of retained contacts satisfies the uniform inequality
\[
 J_p^{\rm good}\le 2+\frac{1}{\eta\delta}+\frac{X\log(2X)}{ru}\,
                    \frac{\max(1-\tau,\eta)}{1-\delta}.
 \tag{E2}
\]
The cap ensures uniformity even at the largest possible prime heights. It avoids assuming an asymptotic comparison for a growing cap.

### Integration against actual support

Set \(M(u)=W_{c,r}(e^u)\), \(u_0=X^{1/3}\), \(U=r^{-1}\log((\lfloor2X\rfloor)!+|c|)\). Assume \(L=L_{c,r}<\infty\), otherwise the conclusion is trivial. For low heights \(u\le u_0\) the ordinary fixed-prime bound \(O(X^{2/3})\) and the support bound in Section 4 yield \(O_L(X/(\log X)^2)=o(X)\) rows. The additive constant in (E2) summed over actual owners is \(O_{\delta,\eta}(M(U))=o(X)\). The deleted nongood rows themselves contribute only \(o(X)\).

Define the bounded, nonincreasing Lipschitz function
\[
 G_{\delta,\eta}(b)=\frac{\max(1-b,\eta)}{r(1-\delta)}
\]
on the relevant interval \(1/3-o(1)\le b\le1+o(1)\). We have \(\tau(u)=\log u/\log X+O_r(\log\log X/\log X)\) uniformly, and (E2) uses the weight \(G_{\delta,\eta}(\tau(u))/u\). The Stieltjes partial-summation calculation of Section 6 applies: differentiation gives a principal term \(G(\tau(u))/u^2\) and a Lipschitz error \(O_{\delta,\eta,r}(1/(u^2\log X))\). The upper endpoint term is \(O((\log U)^{-2})\). Insert \(M(u)\le(L+\varepsilon)u/(\log u)^2\), multiply by \(\log(2X)\), and substitute \(b=\log u/\log X\). The resulting normalized upper bound, for fixed \(\delta,\eta\), is
\[
 (L+\varepsilon)\int_{1/3}^{1}G_{\delta,\eta}(b)b^{-2}\,db+o(1).
\]
Explicitly,
\[
 \int_{1/3}^1\max(1-b,\eta)b^{-2}\,db
     = 2-\log3-\eta-\log(1-\eta).
\]
Take the limsup, then \(\varepsilon,\delta,\eta\downarrow0\). This proves the new coefficient. Summing dyads transfers the bound to upper natural density under the stated internal-prime condition.

### Weighted-liminf criterion

The averaging argument of Section 8 is unchanged except that the good high contacts obey (E2), whose normalized per-prime contribution is of the form (B4) with the same uniform \(O_{\delta,\eta,r}(1)e^{-v}\) additive term and \(g(b)=G_{\delta,\eta}(b)\). The function's Lipschitz property makes the \(o(1)\) error in the argument of \(g\) uniform. The original weighted-liminf support bound controls low heights and the sum of the additive terms exactly as in Section 8. The extra common deletion is a dyadic proportion \(o(1)\) as \(X=e^v\to\infty\), uniformly for all \(v\) in the integration interval \([v_0,V/2]\) since \(v_0\to\infty\). It is counted once, regardless of the number of actual primes, and therefore its normalized integral contribution is \(o(1)\). The same substitution \(b=u_p/v\) in (B5) gives the capped kernel integral above; the limits \(\delta,\eta\downarrow0\) yield \(K_r^{\rm priv}\). The exact dyad-to-prefix identity there transfers the conclusion to upper natural density of good rows.

This substantial improvement to the sparse-support condition is a consequence of the global, rather than adjacent, distinctness of blocks with genuine prime-power contacts. It makes no assertion about an isolated prime that occurs at just one row, provides no bound on unrestricted actual support, and does not solve either remaining fixed-shift case of Erdős #1102.


### Sharper finite occupancy, including exponential separation of all subset sums

The good disjoint blocks in Section 10 also give stronger exact bounds near the largest possible prime heights.

First, sort the normalized gap lengths \(x_{(1)}\le\cdots\le x_{(m)}\). Inequality (E1) applies to every distinct pair, so \(x_{(1)}\ge1\) and \(x_{(j+1)}\ge1+\tau x_{(j)}\). Consequently, with \(t=1-\tau\in(0,1)\),
\[
 x_{(j)}\ge\frac{1-(1-t)^j}{t},\qquad
 S\ge\frac{m}{t}-\frac{(1-t)(1-(1-t)^m)}{t^2}.
 \tag{E3}
\]
In particular \(m\le tS+1/t\). Capping \(\tau\) at \(1-\eta\) as before gives \(J_p^{\rm good}\le1+S\max(t,\eta)+1/\eta\), which yields the same support coefficient without the earlier \(\delta\) parameter.

There is also a uniform uncapped bound
\[
 J_p^{\rm good}\le1+tS+4\sqrt S .
 \tag{E4}
\]
For \(t\sqrt S\ge1\) use \(m\le tS+1/t\le tS+\sqrt S\). In the other case, \((1-t)^j\le e^{-jt}\le1/(1+jt)\) implies \(S\ge\sum_{j=1}^m j/(1+jt)\ge m(m+1)/(2(1+mt))\), so \(m\le2St+\sqrt{2S}<4\sqrt S\). This also covers small \(S\); zero or one contact requires no gaps.

Under the finite critical-support bound, the total \(O(\sqrt S)\) additive error from high primes is \(o(X)\): Stieltjes summation of \(u^{-1/2}\) over \(u_0=X^{1/3}<u\le U=O(X\log X)\), with \(M(u)\ll_Lu/(\log u)^2\), gives \(\sum u^{-1/2}=O_L(\sqrt U/(\log U)^2)\). Multiplication by \(\sqrt{X\log(2X)/r}\) bounds the sum by \(O_{L,r}(X/\log X)\). The per-prime main term in (E4) gives the direct bounded Lipschitz kernel \(g(b)=\max(0,1-b)/r\).

For the weighted-liminf proof, in the notation of Section 8 let \(w=u_p\) and solve \(b+\log b+C_r=w\) as there. The normalized extra \(\sqrt S\) term contributes at most
\[
 O_r(e^{-w/2})\int_{v\ge b} e^{-v/2}v^{-1/2}\,dv
 \ll_r e^{-w/2}e^{-b/2}b^{-1/2}
 =O_r(e^{-w}).
\]
Here the integration is enlarged to all \(v\ge b\), and \(v\) is large throughout the actual averaging interval; the bounded set of small \(w\) is harmless. The original weighted-support argument gives \(\sum_{1<w\le V}e^{-w}=o(\log V)\). Thus the uncapped proof yields the identical direct kernel and stronger individual high-band behaviour, without interchanging a growing cut-off with the limit.

#### Arbitrary subset-sum separation

Choose any collection of disjoint retained gap blocks, not necessarily consecutive, with total normalized length \(W\le S\). For two distinct subsets \(A,B\) of the selected block indices, cancel their intersection first. Write
\[
 R_A=\prod_{i\in A}R_i,\ H_A=\sum_{i\in A}h_i,\qquad
 R_B=\prod_{i\in B}R_i,\ H_B=\sum_{i\in B}h_i
\]
after this cancellation. Treat the empty product as one. The private prime in every block implies \(R_A\ne R_B\). Both products are \(1\bmod p^r\), so the same nonzero difference divided by its gcd is divisible by \(p^r\).

There is a common-factorial-mass estimate for the gcd, **uniform regardless of the number of blocks on either side**. Put \(H_* = \min(H_A,H_B)\). Each \(h_i\ge a\) and \(h_i!\mid R_i\). For each prime power \(q^j\le a\),
\[
 \sum_{i\in A}\left\lfloor\frac{h_i}{q^j}\right\rfloor
 \ge \frac{H_A}{q^j}-|A|
 \ge H_A(1/q^j-1/a),
\]
and likewise for \(B\). The last factor is nonnegative. Summing over prime powers and then taking the minimum of the total valuations yields
\[
 \log\gcd(R_A,R_B)
 \ge H_*\left(\sum_{q^j\le a}\frac{\log q}{q^j}
         -\frac1a\sum_{q^j\le a}\log q\right)
 \ge H_*(\log a-C_0)
 \tag{E5}
\]
for an absolute constant \(C_0\), increased to be at least one if necessary. Indeed Chebyshev's estimate \(\psi(a)\ll a\) and the elementary identity \(\log(\lfloor a\rfloor!)=\sum_{k\le a}\Lambda(k)\lfloor\lfloor a\rfloor/k\rfloor\), divided by \(\lfloor a\rfloor\), give \(\sum_{k\le a}\Lambda(k)/k=\log a+O(1)\). The estimate also holds if one side is empty.

Define \(t_*=1-(\log a-C_0)/\log(2X)\); it is positive and less than one in the high band for large \(X\). If \(s_A=\sum_{i\in A}h_i/a\) and \(s_B\) are the **original** normalized subset sums before cancellation, the difference bound using (E5) proves
\[
 |s_A-s_B|\ge1-t_*\min(H_A,H_B)/a.
 \tag{E6}
\]
The latter minimum is at most \(W/2\) because the remaining groups are disjoint inside the selected collection. Thus whenever \(W\le 1/t_*\), *all* distinct subset sums of the selected normalized gap lengths are separated by at least \(1/2\). If the collection has \(k\) blocks, all \(2^k\) subset sums lie in \([0,W]\). Spacing implies the exponential packing inequality
\[
 2^k\le2W+1.
 \tag{E7}
\]
This is stronger than a three-term progression condition in the short normalized windows where it applies.

For the whole dyad, if \(S\ge1\) put \(w_0=\min(S,1/t_*)\). Partition the normalized row interval into consecutive half-open windows of length \(w_0\), with at most one short final window (allow an extra window for a boundary). Within each window all gaps between its consecutive retained contacts are also disjoint actual gaps, have total normalized length at most \(w_0\), and possess private primes. Applying (E7) to each window gives
\[
 J_p^{\rm good}\le(\lceil S/w_0\rceil+1)
              \bigl(1+\lfloor\log_2(2w_0+1)\rfloor\bigr).
 \tag{E8}
\]
In particular, if \(t_* S\le1\), apply (E7) directly to the entire gap collection instead of using the partition: \(J_p^{\rm good}\le1+\lfloor\log_2(2S+1)\rfloor\). Thus at these extreme heights the individual contact bound is only logarithmic in the normalized interval length, compared with the \(O(\sqrt S+tS)\) bound of (E4) or the earlier progression-free improvement. No single contact is excluded.



## 11. Separating genuinely isolated owners from repeated-prime support

Let \({\cal S}\subset {\cal W}_{c,r}\) be the primes having **exactly one** nonzero physical depth-\(r\) contact \(1\le n<p\), and \({\cal M}={\cal W}_{c,r}\setminus{\cal S}\). These are global multiplicities across all physical rows, not multiplicities inferred from a finite computation. Put
\[
 L_s=\limsup_{Y\to\infty}\frac{\log\log Y}{\log Y}\#({\cal S}\cap[2,Y]),\qquad
 L_m=\limsup_{Y\to\infty}\frac{(\log\log Y)^2}{\log Y}\#({\cal M}\cap[2,Y]).
\]
For fixed \(r\)-power-free nonzero \(c\), the lower natural density of the genuinely \(r\)-power-free rows is at least
\[
 \max\left(0,1-\frac{L_s+(2-\log3)L_m}{r}\right).
 \tag{F1}
\]
Indeed any singleton prime counted in a prefix of rows through \(X\) is at most \((\lfloor X\rfloor!+|c|)^{1/r}\) and obstructs at most one row. By Stirling the logarithm of this height is \((1+o(1))X\log X/r\), so the singleton upper natural density is at most \(L_s/r\). Apply Section 10 to the fixed support subfamily \({\cal M}\) to bound the other contributions. All lower-density claims are trivial if either limsup is infinite. The same argument allows any bounded-multiplicity subclass in place of \({\cal S}\), replacing its count by the sum of its (actual global) multiplicities, or by its fixed multiplicity upper bound times its count. In particular, failure of fixed-shift \(r\)-power-free infinitude forces \(L_s+(2-\log3)L_m\ge r\).

The logarithm separating the critical support growth of singleton and multiple primes is important: singleton primes do not need to be as sparse as the critical repeated-contact support for positive-density conclusions. No upper bound on either unrestricted subfamily is asserted.

### Joint weighted-liminf version

For \(w_p=\log\log p>1\), set
\[
 \Omega_s(V)=\sum_{p\in{\cal S},\,1<w_p\le V}e^{-w_p},\qquad
 \Omega_m(V)=\sum_{p\in{\cal M},\,1<w_p\le V}w_pe^{-w_p}.
\]
Define the **joint** weighted-liminf coefficient
\[
 L^{\rm split}_{\rm av}
 =\liminf_{V\to\infty}
      \frac{\Omega_s(V)+(2-\log3)\Omega_m(V)}{\log V}.
\]
The upper natural density of the genuinely \(r\)-power-free rows is at least
\[
 \max(0,1-L^{\rm split}_{\rm av}/r).
 \tag{F2}
\]
We explicitly use a common liminf subsequence; two separate liminfs need not be simultaneously realized.

For finite \(L^{\rm split}_{\rm av}\), take its realizing subsequence \(V\to\infty\), so \(\Omega_s(V),\Omega_m(V)=O(\log V)\). As in Section 8, average with measure \(dv/v\) on \(v_0\le v\le V/2\), where \(v_0=\exp(\sqrt{\log V})\); this measure has total mass \((1+o(1))\log V\). For multiple primes the direct kernel of (E4) and the proof of Section 8 bound the integrated normalized bad-dyad fraction by
\[
 \left(\frac{2-\log3}{r}+o(1)\right)\Omega_m(V)+o(\log V).
\]
The low-height/additive/deleted-row estimates use only the \(O(\log V)\) bound along this subsequence, not a liminf for the multiple family on its own. The exact dyad-to-prefix identity then yields the same mean upper bound for the normalized multiple-prime prefix fraction.

For a singleton prime, work directly with prefixes of length \(e^v\). Stirling gives
\[
 \log(\lfloor e^v\rfloor!+|c|)\le(1+\varepsilon)e^v v
\]
for every fixed \(\varepsilon>0\) and all sufficiently large \(v\), uniformly on the averaging interval. A singleton in such a prefix must satisfy \(r e^{w_p}\le(1+\varepsilon)e^v v\), so \(v\ge b\) where \(b+\log b=w_p+\log r-\log(1+\varepsilon)\). It contributes at most \(e^{-v}\) to the normalized prefix bad fraction. Its integral is thus bounded by
\[
 \int_{v\ge b}\frac{e^{-v}}{v}\,dv\le e^{-b}/b
   =\frac{1+\varepsilon}{r}e^{-w_p}.
\]
Every possible contributing height obeys \(w_p\le v+\log v+O_r(1)\le V\) on the averaging interval when \(V\) is large. The finite set of primes with \(w_p\le1\) has negligible integral because \(v\ge v_0\to\infty\). Summing the above bounds, and adding the multiple-prime prefix estimate, bounds the weighted average normalized total bad fraction by \(L^{\rm split}_{\rm av}/r+O_r(\varepsilon)+o(1)\). Let \(\varepsilon\downarrow0\), and choose prefixes realizing at most the weighted average; their sizes tend to infinity. Internal primes do not matter for the fixed \(r\)-power-free shift beyond finitely many rows. This proves (F2).

## 12. Density-one exclusion of much denser fixed prime subfamilies in a wide extreme-height band

Let \({\cal B}\) be any fixed prime family (it may consist only of actual owners), with \(M_B(u)=\#\{p\in{\cal B}:\log p\le u\}\). Suppose that
\[
 M_B(u)=o(u/\log u).
 \tag{G1}
\]
For every fixed \(K>0\), on a density-one set of rows there is **no actual exterior depth-\(r\) owner** \(p\in{\cal B}\) satisfying
\[
 \log p\ \,\ge\, n\exp(-K\sqrt{\log n}).
 \tag{G2}
\]
This condition is much weaker than the global support condition of Section 10; it applies only to the specified high band. More generally the upper density of rows having such an owner is at most \(O_{K,r}(L_1)\) where \(L_1=\limsup_{u\to\infty}M_B(u)\log u/u\), with a constant independent of the fixed family.

To prove this, in the dyad \([X,2X]\) set \(v=\log X\), \(u_0=Xe^{-K\sqrt v}\), and \(U=r^{-1}\log((\lfloor2X\rfloor)!+|c|)\). The function \(n e^{-K\sqrt{\log n}}\) is increasing eventually, so (G2) forces \(u=\log p\ge u_0\). This is a subrange of the high band of Section 10. Put \(T=2e X\log(2X)/r\). The variables of (E4) satisfy
\[
 tS=\frac{X}{ru}\log(T/u),\qquad
 \sqrt S=\sqrt{X\log(2X)/(ru)}.
\]
The common deleted exceptional row set costs \(o(X)\). For large \(X\), take \(M_B(u)\le (L_1+\varepsilon)u/\log u\) uniformly in the prime range, if \(L_1<\infty\). We have \(\log u\asymp v\) uniformly there, \(U=O_r(Xv)\), \(T\ge U\), \(T/U=O_r(1)\), and \(d=\log(T/u_0)=O_{K,r}(\sqrt v)\). The constant term in (E4) summed over the support gives \(O_r((L_1+\varepsilon)X)\). For its square-root term, Stieltjes partial summation gives
\[
 \sum_{u_0\le \log p\le U,\,p\in{\cal B}}u^{-1/2}
 \ll (L_1+\varepsilon)\sqrt U/v,
\]
so after multiplying by \(\sqrt{X\log(2X)/r}\) the sum is again \(O_r((L_1+\varepsilon)X)\). For the main spacing term use the positive decreasing weight \(u^{-1}\log(T/u)\). The upper boundary contributes \(O_r((L_1+\varepsilon)/v)\) before multiplication by \(X/r\). The integral is bounded by
\[
 \ll \frac{L_1+\varepsilon}{v}
      \int_{u_0}^{U}\frac{\log(T/u)+1}{u}\,du
 \le \frac{L_1+\varepsilon}{v}(d^2/2+d)
 \ll_{K,r} L_1+\varepsilon.
\]
Endpoint inclusions change only the same upper Stieltjes estimates; equivalently start just below \(u_0\) with the same asymptotic. Hence (E4) proves the quantitative \(O_{K,r}(L_1)\) dyadic density result after sending \(\varepsilon\downarrow0\); dyadic summation transfers it to natural density. Under (G1), \(L_1=0\), proving the asserted density-one exclusion.

### Explicit high-band applications to Pell-coordinate actual square owners

Use \(r=2\), write \(D_-(p)=\operatorname{sf}(p^2-1)\) and \(D_+(p)=\operatorname{sf}(p^2+1)\). The [Pell-coordinate critical-support bounds](factorial-pell-coordinate-critical-support.md), equations (2.1) and (3.1), imply (G1) for the fixed families with either condition
\[
 D_-(p)\le o\left(\frac{\log p}{\log\log p}\right),
 \qquad
 2<D_+(p)\le o\left(\frac{\log p}{\sqrt{\log\log p}}\right).
 \tag{G3}
\]
Here each little-o condition means a specific fixed function tending to zero relative to the stated threshold, not a varying unconstrained prime family. For each fixed constant \(B>0\), use those equations at exponents \(1\) and \(1/2\) respectively to obtain \(M_B(u)=O(Bu/\log u)\); then take \(B\downarrow0\). Thus such families are excluded on density-one rows throughout (G2).

For any fixed integer \(s\ge1\), one can instead restrict \(D_-\) to at most \(s\) prime factors, or \(D_+>2\) to at most \(s\) odd prime factors. Both have (G1) for the larger kernel cutoff
\[
 D_\pm(p)\le o\left(\frac{\log p}{(\log\log\log p)^{s-1}}\right).
 \tag{G4}
\]
For a fixed initial coefficient \(B\), put \(Z=B u/(\log\log u)^{s-1}\). Equation (5.1) of the cited Pell-coordinate note bounds the number of eligible squarefree kernels by \(O_s(Bu/\log u)\), with the same bound when restricting to the even negative cores. The latter each yield at most one prime globally outside the separated core 2. For positive cores use the decreasing doubling-index argument of that note: the \(i\)-th highest eligible prime has logarithm at most \(u/2^i\), requiring its kernel to be at most \(B(u/2^i)/(\log\log(u/2^i))^{s-1}\). For \(i\le(\log_2u)/2\) the almost-prime count is \(O_s(B 2^{-i}u/\log u)\) uniformly, and for larger \(i\) down to a fixed logarithmic lower cutoff the trivial number-of-kernels bound has sum \(O_{B,s}(\sqrt u)\); finitely small primes do not matter. Summation and then \(B\downarrow0\) establish (G4).

At the upper fixed proportion of the factorial logarithmic height, these bounds give especially simple row-relative improvements. For every fixed \(\delta>0\) and fixed function \(\varepsilon(n)\to0\), the high owners \(p\ge\exp(\delta n\log n)\) are excluded on density-one rows whenever any one of
\[
 \begin{aligned}
 D_-(p)&\le\varepsilon(n)n,\\
 2<D_+(p)&\le\varepsilon(n)n\sqrt{\log n},\\
 D_\pm(p)&\le\varepsilon(n)\frac{n\log n}{(\log\log n)^{s-1}}
 &&\text{with the respective bounded-factor condition above}
 \end{aligned}
\]
holds. In the last line retain \(D_+>2\) for the negative-norm side. To justify row-dependent thresholds, the functions of \(u=\log p\) used in (G3)–(G4) are eventually increasing and, at \(u=\delta n\log n\), have respective scales \(\delta n\), \(\delta n\sqrt{\log n}\), and \(\delta n\log n/(\log\log n)^{s-1}\). For every fixed \(B>0\), sufficiently large rows meeting a displayed condition therefore lie in its fixed-coefficient prime family with counting limsup \(L_1=O_s(B)\). Apply the quantitative form of the high-band estimate and then let \(B\downarrow0\). These widen the previous high-owner core cutoffs in Section 4 of the Pell-coordinate note by a full logarithmic factor. All high-band applications require an actual exterior divisibility, including singleton primes, and allow unrestricted square parts of the neighbors. The complementary generic owner families remain uncontrolled.



## 13. Prefix triangular independence, including the initial factorial, and an explicit extreme-height coefficient

The high-band density conclusion of Section 12 can be quantified with an explicit coefficient, and has a weighted-liminf extension. In fact the independent-subset argument does not require private primes to be absent from **later** blocks. A triangular order of the witnesses suffices, allowing an entire prefix rather than a single dyad and including its initial factorial.

Put
\[
 C_E=\sum_{j\ge1}\frac1{2^j-1}=1.6066951524\ldots,
 \qquad L_1=\limsup_{u\to\infty}\frac{M_B(u)\log u}{u}.
\]
For any fixed \(K\ge0\) and fixed prime family \({\cal B}\), the upper natural density of rows with an actual exterior depth-\(r\) owner in \({\cal B}\) obeying (G2) is at most
\[
 \min\left(1,\frac{C_E+K^2/2}{r}L_1\right).
 \tag{H1}
\]
Define also
\[
 L_1^{\rm av}=\liminf_{Y\to\infty}
       \frac{\displaystyle\sum_{p\in{\cal B},\,p\le Y,\,\log\log p>1}1/\log p}
                 {\log\log\log Y}.
\]
Then the upper natural density of rows avoiding those actual high-band owners is at least
\[
 \max\left(0,1-\frac{C_E+K^2/2}{r}L_1^{\rm av}\right).
 \tag{H2}
\]
These are implications from the support bound on the specified prime family; they do not assert unrestricted high-band prime-support sparsity.

### Triangular independence of all blocks in a prefix

Call an integer \(n\) good when its preceding interval \((n-\lfloor n^{1/4}\rfloor,n]\) contains a prime. Zaccagnini's theorem as used in Section 10, applied on dyads with fixed length \(\lfloor X^{1/4}\rfloor\), implies that the nongood integers through \(X\) are \(o(X)\): within each dyad the fixed length is no larger than \(\lfloor n^{1/4}\rfloor\), and summing the dyadic exceptional bounds gives the density statement. This common set is deleted once.

Write \(v=\log X\). Discard also the at most \(X/v=o(X)\) rows below \(X/v\). On the remaining rows (G2) implies
\[
 u=\log p\ge u_0:=X e^{-K\sqrt v}/v .
\]
Every possible exterior owner obeys \(u\le U=r^{-1}\log(\lfloor X\rfloor!+|c|)\), and \(rU=(1+o(1))Xv\). The lower endpoint exceeds \(X^{1/3}\) for large \(X\). For a prime in this range, enlarge its considered contacts to all retained good contacts in the physical prefix, listed as \(n_0<\cdots<n_{J-1}<p\). If there are none the bound is trivial. We will represent the contacts by **\(J\) blocks**, including the initial one.

Let \(h_0=n_0\), \(P_0=n_0!\), \(Q_0=P_0/(-c)\). For \(1\le i<J\) put \(h_i=n_i-n_{i-1}\), \(P_i=n_i!/n_{i-1}!\), \(Q_i=P_i\). Here the rational \(Q_0\) is a \(p\)-unit (for large rows \(p\nmid c\)), and every \(Q_i\equiv1\pmod{p^r}\). Define \(C_c=\log(2+2|c|)\) and
\[
 a=\frac{ru-C_c}{v},\qquad S=X/a.
\]
The first actual contact implies \(ru\le\log(n_0!+|c|)\le n_0 v+\log(1+|c|)\), so \(h_0\ge a\). Each later gap has \(p^r\mid P_i-1\), with \(P_i>1\), and hence \(h_i\ge ru/v\ge a\). Uniformly in this range, \(a\ge (r+o(1))X e^{-K\sqrt v}/v^2\gg X^{1/4}\). Thus each later block contains a prime \(q_i\) from the short backward interval at \(n_i\). In particular
\[
 q_i>n_{i-1}\quad\text{and hence }q_i\text{ divides none of }P_0,\ldots,P_{i-1}, |c|.
\]
It may divide later blocks, which causes no problem. For any nontrivial comparison of two products of distinct \(Q_i\)'s, cancel their common indices first. If the largest remaining index is \(i\ge1\), the prime \(q_i\) belongs to exactly one side, as all other indices present are smaller. If only index 0 remains, \(Q_0\ne1\) since \(n_0!>|c|\). Thus the two products are always distinct, giving triangular multiplicative independence for the comparisons in question.

For two such subsets \(A,B\) after cancellation, write \(P_A=\prod_{i\in A}P_i\), \(H_A=\sum_{i\in A}h_i\), and similarly for \(B\). Either index 0 occurs on one side or it does not occur. Clearing the fixed rational denominator gives a nonzero integer difference \(\Delta\), of the form \(P_A-P_B\) or \(P_A-(-c)P_B\) up to interchange/sign. Both rational products were \(1\bmod p^r\); thus \(p^r\mid\Delta\) and \(|\Delta|\le(1+|c|)X^{\max(H_A,H_B)}\). Let \(D=\gcd(P_A,P_B)\). It divides \(\Delta\) and is coprime to \(p\), since all integer labels are below \(p\). Every \(P_i\) is divisible by \(h_i!\), including the initial one. The same elementary factorial-mass argument (E5) therefore yields
\[
 \log D\ge\min(H_A,H_B)(\log a-C_0),
\]
where the fixed absolute \(C_0\ge1\) is as in (E5). Taking logs of the nonzero multiple \(\Delta/D\) and allowing \(C_c\) for its fixed factor proves the normalized inequality
\[
 |s_A-s_B|\ge1-t_*\min(H_A,H_B)/a,qquad
 t_*=1-(\log a-C_0)/v.
 \tag{H3}
\]
Here \(s_A,s_B\) denote the original normalized subset sums before cancellation. Throughout the relevant range \(a\) tends to infinity and is less than \(X\) for large \(X\), by Stirling and the definition of \(U\); thus \(0<t_*<1\). The total normalized length of all \(J\) blocks is \(n_{J-1}/a\le S\).

For any two singleton index subsets, (H3) gives exactly the all-pair comparison used in (E3), now with \(\tau=1-t_*\) and \(J\) block lengths instead of \(J-1\). The sorted recurrence and its two-case estimate therefore give
\[
 J\le t_*S+4\sqrt S.
 \tag{H4}
\]
For any two original subsets the minimum of the remaining disjoint total lengths in (H3) is at most \(S/2\). Hence if \(t_*S<2\), their normalized sums are separated by at least \(1-t_*S/2\). There are \(2^J\) such sums in \([0,S]\), giving
\[
 2^J\le 1+\frac{S}{1-t_*S/2}.
 \tag{H5}
\]
The inclusion of the initial factorial is what replaces the earlier count of \(J-1\) independent gap products by \(J\).

### Exact support coefficient for prefixes

Assume \(L_1<\infty\); the other case is trivial. Fix \(B>1\), and split the prime range into \(u_0\le u<U/B\) and \(U/B\le u\le U\). For the upper range put \(x=u/U\). Uniformly for fixed \(B\), \(S=(1+o(1))/x\le(1+o(1))B\), and \(t_*=(\log S+C_0)/v\), so \(t_*S=o(1)\). For every fixed \(\varepsilon>0\), (H5) gives, for large \(X\),
\[
 J\le j_\varepsilon(x):=
       \left\lfloor\log_2\left(1+\frac{1+\varepsilon}{x}\right)\right\rfloor
 =\sum_{k\ge1}{\bf1}_{x\le(1+\varepsilon)/(2^k-1)}.
\]
In this upper range the sum has only a bounded number of terms depending on \(B,\varepsilon\). Bound each layer's count by \(M_B(\min(U,(1+\varepsilon)U/(2^k-1)))\), retaining only nonempty layers. Since all represented heights are comparable to \(U\) for fixed \(B\), their logarithms are \((1+o(1))v\). Thus the limsup of the normalized upper-range contribution is at most
\[
 \frac{L_1}{r}\sum_{k\ge1}\min\left(1,\frac{1+\varepsilon}{2^k-1}\right).
\]
Allowing all layers can only increase the bound. As \(\varepsilon\downarrow0\), the sum tends to \(C_E\) by geometric domination. This estimate is independent of \(B\).

For the lower range apply (H4). Put \(T=Xv/r\). Uniformly there, \(S=(1+o(1))T/u\), so the main term satisfies
\[
 t_*S=\frac{X(\log S+C_0)}{ru-C_c}
 \le(1+o(1))\frac{X}{ru}(\log(T/u)+C_1)
\]
for a fixed \(C_1>C_0+1\). The support bound \(M_B(u)\le(L_1+\varepsilon)u/\log u\) and Stieltjes partial summation against \(u^{-1}(\log(T/u)+C_1)\) give a boundary term \(O_{B,r}((L_1+\varepsilon)/v)\) and integral
\[
 (L_1+\varepsilon)\int_{u_0}^{U/B}
      \frac{\log(T/u)+C_1+1}{u\log u}\,du.
\]
The logarithms \(\log u=(1+o(1))v\) uniformly, while
\[
 \log(T/u_0)=K\sqrt v+2\log v-\log r,qquad
 \log(TB/U)=O_{B,r}(1).
\]
Consequently the integral has limsup at most \((L_1+\varepsilon)K^2/2\): the principal numerator integrates to half the difference of the squares of these last two logarithms, and the constant part is \(O_{B,K,r}(\sqrt v+\log v)=o(v)\). After normalization by \(X\), the lower-range main term is therefore at most \((L_1+\varepsilon)K^2/(2r)+o(1)\). Endpoint conventions can be handled by starting just below \(u_0\) in the same asymptotic range.

The lower-range square-root error in (H4) sums to \(O_r((L_1+\varepsilon)X/\sqrt B)\): as in Section 12, partial summation bounds the sum of \(u^{-1/2}\) by \(O((L_1+\varepsilon)\sqrt{U/B}/v)\), and one multiplies by \(O_r(\sqrt{Xv})\). Here the constants are independent of fixed \(B\) as \(X\to\infty\), since \(\log u\ge v/2\) throughout. Sum the upper and lower contributions, add the \(o(X)\) common discarded rows, take limsups, and send \(\varepsilon\downarrow0\) and \(B\to\infty\). This proves (H1).

### Weighted-liminf version at the same coefficient

Write \(w=\log\log p\) so \(u=e^w\), and put \(\Omega_B(V)=\sum_{p\in{\cal B},\,1<w\le V}e^{-w}\). Assume finite \(L_1^{\rm av}\) and take its realizing subsequence \(V\to\infty\), with \(\Omega_B(V)=O(\log V)\). As before average the normalized bad **prefix** proportion with \(dv/v\) on \([v_0,V/2]\), \(v_0=\exp(\sqrt{\log V})\). The common exceptional row proportion and rows below \(X/v\) are uniformly \(o(1)\) on this interval.

For each possibly contributing prime we have \(w\ge v-K\sqrt v-\log v\) by the retained cutoff and \(re^w\le e^v v\) by the actual factorial height for large \(v\). Hence \(w\to\infty\) uniformly, \(w\le V\) and
\[
 v=w+O_{K,r}(\sqrt w+\log w),\qquad
 w-O_r(\log w)\le v\le w+K\sqrt w+O_{K,r}(\log w).
 \tag{H6}
\]
To see the second upper estimate, first use the two height inequalities to obtain \(v\sim w\) and \(v-w=O_{K,r}(\sqrt w+\log w)\), hence \(\sqrt v=\sqrt w+O_{K,r}(1)\), and substitute into the retained cutoff.

Put \(x=re^w/(e^v v)\), an exact decreasing variable in \(v\), with \(0<x\le1\) for actual possible contributors. For the upper part \(x\ge1/B\) and fixed \(B\), the preceding subset-sum bound gives \(J\le j_\varepsilon(x)\), since now \(S=(1+o(1))/x\) uniformly. The exact substitution
\[
 \frac{dx}{dv}=-x(1+1/v),\qquad
 \frac{e^{-v}}{v}\,dv=-\frac{dx}{re^w(1+1/v)}
\]
bounds its integrated normalized contribution by
\[
 \frac{e^{-w}}r\int_0^1 j_\varepsilon(x)\,dx
 =\frac{e^{-w}}r\sum_{k\ge1}\min\left(1,\frac{1+\varepsilon}{2^k-1}\right).
\]
The enlargement of the integration range is harmless.

For the lower part \(x<1/B\), the main term of (H4), divided by \(X=e^v\), is at most
\[
 \frac{1+o(1)}{re^w}\bigl(v-w+\log v-\log r+C_1\bigr)
\]
uniformly in actual large heights; it is nonnegative there. Integrating on the permitted interval in (H6), bound its numerator by \(\max(v-w,0)+O_{K,r}(\log w)\) and use \(v=(1+o(1))w\). The integral with measure \(dv/v\) is at most \((K^2/2+o(1))e^{-w}/r\), uniformly as \(w\to\infty\), since
\[
 w^{-1}\int_0^{K\sqrt w+O(\log w)}t\,dt=K^2/2+o(1)
\]
and the constant-logarithm error integrates to \(o(1)\). Finally the square-root error, normalized and integrated on \(x<1/B\), is bounded by
\[
 O_r(e^{-w/2})\int_{v\ge b_B}e^{-v/2}v^{-1/2}\,dv
      \ll_r e^{-w}/\sqrt B,
\]
where \(b_B+\log b_B=w+\log(Br)\). This again follows by monotonicity of the denominator and evaluation of the exponential integral.

Summing over primes gives total integrated normalized bad-prefix proportion at most
\[
 \left[\frac{C_E+K^2/2+O(\varepsilon)}{r}
                 +O_r(1/\sqrt B)+o(1)\right]\Omega_B(V)+o(\log V).
\]
All uniform errors are harmless on the chosen subsequence. The measure of the averaging interval is \((1+o(1))\log V\); divide by it and send \(\varepsilon\downarrow0,B\to\infty\). Choosing prefixes with bad proportion no greater than the resulting mean yields (H2). In particular this is a positive-density-in-some-prefix criterion when \(L_1^{\rm av}<r/(C_E+K^2/2)\).

Neither the triangular independence nor the explicit high-band constants bound the actual support of the unrestricted singleton family. The theorem applies only to the selected owner heights (G2) and specified prime support. Its inclusion of the initial factorial is exact, even for negative fixed shifts and for genuinely isolated one-contact primes.

