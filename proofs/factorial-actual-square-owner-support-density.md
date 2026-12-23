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

No estimate for the unrestricted actual support function \(W_c\) is supplied. The coefficient one comes from the balance of a fixed-prime ordinary fibre bound and the large-prime square-contact spacing bound; it is not an optimality assertion about the true support.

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
