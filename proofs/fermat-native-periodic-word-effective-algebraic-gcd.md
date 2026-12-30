# Effective high-index ceiling for native owners with fixed periodic half-word templates

AI-assisted proof note, 30 December 2026. Uses the named independently checked Effective Subspace Theorem in its stated number-field generality. The new number-field gcd estimate extends the earlier rational two-scale grid argument; the application is a genuine owner height bound for a structured actual compatible Pell profile, not an unrestricted square-owner exclusion.

Fix \(s_0\ge1,\ U=2^{2^{s_0-1}}\), an odd prime rank r, \(X=U^r\), and an actual odd prime owner \(p^2\mid X^2+1\) with \(\operatorname{ord}_p(2)=2^{s_0+1}r\). As in the companion continued-fraction proofs, \(R=(X^2+1)/p^2\) is nonsquare and \((X,p)\) is its least positive negative-Pell solution. The least period is odd, with positive half-word and matrix first row \((u,v)\) satisfying \(p=u^2+v^2\).

Fix three digit words A, B, C with B nonempty, A and C possibly empty. Suppose the half-word has the fixed periodic template \((A,B^k,C)\) for some positive integer k (here \(B^k\) means k repetitions of B). Then every such actual owner has the effective height bound
\[
                       \log p\ll_{s_0,A,B,C}
                       r\,\frac{\log_3 r}{\log_2 r}. \tag{1}
\]
Iterated logs are truncated at fixed small arguments. This is asymptotically stronger than the general named EffectiveABC ceiling \(O_{s_0}(r/\log_3 r)\) for these profiles. No height or distribution assumption on p is made beyond the actual owner and template. A fixed finite palette of templates is allowed. The proof's gcd ingredient works already at first-level divisibility; the Pell identification is used only for actual owners to encode p by the half-word.

## 1. Number-field effective two-scale S-unit common-ideal bound

Let K be a fixed number field of degree D, and S a fixed finite set of finite primes of K, with all archimedean places understood as selected. For independent nonzero S-units u,v (multiplicative independence modulo equality; equivalently no nontrivial product equals 1), and a nonzero integral ideal \(\mathfrak Q\) supported outside S such that \(u,v\equiv1\bmod\mathfrak Q\), put
\[
 n=1+h(u),\quad m=1+h(v),\quad N=\max(n,m),\quad
 g=D^{-1}\log N_{K/\mathbb Q}\mathfrak Q.
\]
Here h is the usual absolute logarithmic height. Then
\[
                         g\ll_{K,S}
       \sqrt{\frac{nm\log_3 N}{\log_2 N}} . \tag{2}
\]
All constants and thresholds are effective using the named theorem below. This is an algebraic number-field extension of the companion rational two-scale and many-generator grid results, not an assumption of an effective version of Corvaja–Zannier.

### Named quantitative input

Use the exact [EffectiveSubspace statement](https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/logs/EffectiveSubspace.lean), as independently checked in the parent proof collection. Its actual statement quantifies over any fixed NumberField K: for dimension d≥2, a finite list of L available K-linear forms with independent selected frames at all infinite places and chosen finite places, and the normalized product at most \(\exp(-(d+1/(n_0+1))D h(\mathbf x))\), it produces a nonzero K-linear relation of projective height at most \(4^d(d+1)^2(1+h_{\rm list})\), provided \(h(\mathbf x)\) exceeds its explicit threshold. For fixed K and fixed \(n_0=0\) or 1, with list height zero and \(L=O(d^2)\), the threshold is bounded by
\[
 \exp(\exp(O_K(d\log(d+2))))
       \left(1+\sum_{\mathfrak p\ {\rm selected}}\log N\mathfrak p\right)
\]
(the field-discriminant term is fixed). The projective heights here are the normalized heights appearing as \(\mathrm{affineHeight}\) in the statement; the left product uses the relative norm and archimedean weights, hence the D factor. Only coordinate forms, sums, and differences with coefficients \(0,\pm1\) are used. We explicitly retain K fixed throughout.

### A short K-linear unit relation gives a small ratio

Suppose a nontrivial relation
\[
                  \sum_{j=1}^{M} b_j U_j=0
\]
has nonzero coefficients \(b_j\in K\) of heights at most T, and distinct S-units \(U_j\). Then some ratio of distinct terms' units has height at most
\[
          \exp(\exp(O_{K,S}(M\log(M+2))))(1+T). \tag{3}
\]
For two terms this follows from \(U_i/U_j=-b_j/b_i\). Otherwise set \(x_j=b_jU_j\) for \(1\le j<M\) and enlarge S by finite primes in the coefficient supports. Their total additional norm-log mass is \(O_K(MT)\): for each coefficient finite nonzero valuations are bounded in sum by \(D(h(b_j)+h(b_j^{-1}))\). At each selected place (including all archimedean ones), replace a largest coordinate form by the sum of all \(M-1\) coordinate forms; these frames are independent. The replacement changes the product of coordinate norms by \(|b_MU_M|/\max_j|x_j|\). Thus the product formula gives the normalized total product **exactly** \(H(\mathbf x)^{-D M}\): all term norms multiply to one over selected places because outside those places the terms are units. This satisfies the named theorem with dimension \(M-1,n_0=0\).

If its height threshold fails, any coordinate ratio \(x_i/x_j\) has height at most \(h(\mathbf x)\), and converting to \(U_i/U_j\) costs at most \(2T\); this yields (3). Otherwise obtain a nonzero relation among the first \(M-1\) terms. Normalize one nonzero output coefficient to 1; every resulting coefficient has height at most the given projective height \(4^{M-1}M^2\). Multiply by its old \(b_j\), discard zeros, and continue with fewer terms. The coefficient-height increase summed over at most M steps is \(\exp(O(M))\), so the threshold at every step is bounded by the right side of (3), with a fixed larger constant. This proves (3); no nondegeneracy of the relation is needed.

### Two-scale adapted grid

For any S-unit \(w\ne1\) with \(w\equiv1\bmod\mathfrak Q\), the normalized contribution of \(\mathfrak Q\) to \(h((w-1)^{-1})\) is at least g, hence \(h(w)\ge g-\log2\). In particular \(g\le n,m\). Assume, to obtain a contradiction, that \(g\) exceeds a sufficiently large fixed multiple of the right side of (2). Then \(g\gg N\log_3 N/\log_2N\) by using \(\min(n,m)\ge g\) in this assumption.

Choose a sufficiently large fixed constant \(C_0\), put \(I=\lceil C_0m/g\rceil,\ J=\lceil C_0n/g\rceil\), and use the \(d=(I+1)(J+1)-1\) coordinates
\[
             x_{ij}=u^iv^j-1,\qquad
             0\le i\le I,\ 0\le j\le J,\ (i,j)\ne(0,0).
\]
All monomials are distinct by independence. We have \(d\asymp_{C_0}nm/g^2\), and \(Ih(u)+Jh(v)\le d g/4\) with \(C_0\) large enough.

At each selected place choose a smallest monomial in the full grid, including 1, as anchor. If it is 1 use the coordinate forms; otherwise retain its coordinate and replace each other coordinate by the difference from the anchor coordinate. These are independent frames from \(O(d^2)\) forms of list height zero. To bound the product of raw form values: for each non-anchor monomial, the triangle inequality costs at most its own norm times a factor 2 at archimedean places and 1 at finite places. The same applies if the anchor is 1. If it is not 1, its own coordinate costs at most \(\max(1,|u^i v^j|)\) times that local factor, instead of the monomial norm itself. The total additional anchor log cost over selected places is at most \(D(Ih(u)+Jh(v))\). This uses the product formula for each of u,v, since the negative log absolute values sum to D times their respective heights. All monomial norm products cancel by the same formula. At unselected places the coordinate max norm is at most 1, and the common ideal gives their total product at most \(\exp(-Dg)\). Accounting for normalization, the left-hand side is bounded by
\[
 \exp\{-D d h(\mathbf x)+D(Ih(u)+Jh(v)+d\log2-dg)\}.
\]
The archimedean triangle cost \(D d\log2\) includes all infinite-place weights. The height satisfies
\[
 \max(h(u),h(v))-\log2\le h(\mathbf x)
          \le Ih(u)+Jh(v)+\log2,
\]
the lower bound from coordinate ratios \(x_{20}/x_{10}=u+1,\ x_{02}/x_{01}=v+1\), and the upper bound from the local maximum on the rectangle. Thus for large g the normalized product is at most \(\exp(-D(d+1/2)h(\mathbf x))\), satisfying the named theorem with \(n_0=1\).

By increasing the constant in the contradictory assumption, \(d\log(d+2)\) is at most an arbitrarily small fixed multiple of \(\log_2 N\). Hence the double-exponential multiplier in the threshold, and in (3) with \(M=d+1\), is \(N^{o(1)}\) in the weaker sense sufficient here: \(\exp((\log N)^\theta)=N^{o(1)}\) for a fixed \(\theta<1\). The grid's finite-place support S is fixed. Since \(h(\mathbf x)\gg N\), the threshold is satisfied. We obtain a nonzero K-linear relation among the \(x_{ij}\) of bounded projective height; normalize one coefficient, then collect the constants. This is a nonzero relation among at most \(d+1\) distinct monomials (including 1 if its coefficient is nonzero), with coefficient heights \(\exp(O_K(d))=N^{o(1)}\). Apply (3). Two distinct monomials have ratio height \(N^{o(1)}\). Their quotient is a nonidentity S-unit congruent to 1 modulo \(\mathfrak Q\), however, and has height at least \(g-\log2\gg N\log_3 N/\log_2 N\). This contradiction proves (2).

## 2. Application to fixed periodic half-word templates

Let \(M_A,M_B,M_C\) be the respective matrix products of \(V(a)=\begin{pmatrix}a&1\\1&0\end{pmatrix}\); empty words have identity product. The half-matrix at k is \(M_A M_B^k M_C\). The nonempty positive word B gives a matrix in GL₂(Z) with determinant \(\delta=\pm1\), positive trace, and two distinct real eigenvalues \(\lambda>1,\mu=\delta/\lambda\). In fact for a single positive digit this is immediate, and for longer words all entries are positive and the Perron root exceeds 1. A rational eigenvalue would be an integer unit because the characteristic polynomial is monic with constant \(\pm1\), impossible for \(\lambda>1\). Thus \(\lambda\) is a quadratic irrational real algebraic unit, multiplicatively independent from 2, even modulo roots of unity.

Diagonalizing, the first row of \(M_A M_B^k M_C\) has entries
\[
 u=a\lambda^k+b\mu^k,\qquad v=c\lambda^k+d\mu^k,
\]
with fixed real algebraic coefficients \(a,b,c,d\) in \(\mathbb Q(\lambda)\). The dominant coefficient pair \((a,c)\) is nonzero by positivity of the Perron eigenvector and the nonnegative nonzero first row of \(M_A\), and invertibility of \(M_C\). The subdominant pair \((b,d)\) is also nonzero: otherwise the nonzero rational row of \(M_A\) would be a left eigenvector of \(M_B\) for the irrational eigenvalue \(\lambda\) (or, equivalently, its subdominant component would vanish before multiplication by the invertible \(M_C\)), impossible since a rational eigenvector forces rational eigenvalue. Thus \(a^2+c^2>0,\ b^2+d^2>0\), and
\[
 p=(a^2+c^2)\lambda^{2k}+2(ab+cd)\delta^k
             +(b^2+d^2)\lambda^{-2k}.
\]
In particular \(\log p=2k\log\lambda+O_{A,B,C}(1)\) as k increases. For each parity choice define the fixed quadratic
\[
 f_\pm(T)=(a^2+c^2)T^2\pm2(ab+cd)T+(b^2+d^2),
\]
choosing the sign according to \(\delta^k\). Every root is nonzero. Choose a single fixed number field K containing \(\lambda\), all coefficients and all roots of both quadratics, and a finite S containing all prime support of 2, the coefficients and their nonzero roots, and denominators. In particular \(\lambda\) is a unit at all finite places. Since
\[
                       p\lambda^{2k}=f_{\delta^k}(\lambda^{2k}),
\]
at any prime \(\mathfrak p\) of K over p, for all p outside the finite support list, at least one root \(\alpha\) of the relevant quadratic satisfies \(\lambda^{2k}\equiv\alpha\bmod\mathfrak p\). This follows by factoring the quadratic over K and the unit leading coefficient at \(\mathfrak p\); it holds even with repeated roots. Hence for
\[
               U_1=2^{2^{s_0+1}r},\qquad U_2=\lambda^{2k}/\alpha
\]
we have \(U_1,U_2\equiv1\bmod\mathfrak p\). The first congruence uses genuine native order, not a candidate sieve. Square depth is not needed in this final first-level congruence.

For each fixed \(\alpha\), these two S-units are independent for all sufficiently large k, uniformly in r. Indeed a relation \(2^{2^{s_0+1}r m}(\lambda^{2k}/\alpha)^n=1\) with integers m,n, not both zero, requires \(n\ne0\). At any fixed prime of K over 2, \(\lambda\) is a unit, so valuation fixes the rational number \(2^{s_0+1}r m/n=v_{\mathfrak q}(\alpha)/v_{\mathfrak q}(2)\), independent of r,k. At a complex embedding extending the chosen positive value of \(\lambda\), take absolute values and logarithms of the relation and divide by \(n\). This gives \(2k\log\lambda=\log|\alpha|-(2^{s_0+1}r m/n)\log2\), a fixed constant. Thus at most one k can occur per fixed \(\alpha\). Bounded k gives bounded p and finitely many ranks.

Apply (2) with \(\mathfrak Q=\mathfrak p\). Its \(g\ge D^{-1}\log p\), and the heights of \(U_1,U_2\) are \(O(r),O(k+1)\), respectively. Also \(k\ll r\) because \(p\le X^2+1\) and \(\log p\asymp k\). Hence \(N\asymp r\), and
\[
 \log p\ll \sqrt{r k\,\log_3 r/\log_2 r}.
\]
Using \(k\asymp\log p\) gives (1).

## Scope and significance

The argument excludes every fixed repeated-block half-word template (fixed surrounding words allowed) from the near-ceiling height sector above a constant times \(r\log_3 r/\log_2 r\) in logarithmic owner height. It gives an effective algebraic-height constraint independent of any fixed-period bound or word-count density argument. It does not imply relative density zero for unrestricted owner heights within these templates: the remaining number of possible integer repetition parameters is still larger than the number of prime ranks by logarithmic factors. It also does not extend automatically to several independent unbounded blocks, because their Laurent polynomial roots then move and K,S need not remain fixed. No generic high-index square-owner or fixed-shift recurrence is eliminated.
