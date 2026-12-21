# Effective fractional-power profiles and algebraic sums of factorial cofactors

AI-assisted proof note, 22 December 2026. For the stronger rational approximation theorem with fixed exponent, see [the resolved Vojta surface argument](factorial-cofactor-roth-vojta.md). This note provides an explicit moving-exponent inequality and a different higher-abc argument for multiple genuinely algebraic terms.

Let \(c\ne0\) be a fixed integer, \(x=n!\), \(V=\log x\), \(R\mid x+c\) a powerful positive divisor, and \(A=(x+c)/R\). This includes any genuine prime-square owner \(R=p^2\) with exterior \(p>n\), without any additional upper or lower cutoff on \(p\). A result about the cofactor's shape is not a bound on unrestricted square divisors.

For fixed positive integers \(s,d\) and fixed rational \(\lambda>0\), put \(\alpha=s/d\). If \(\alpha>1\), then, for every fixed \(\theta<1-1/\alpha\), there are no sufficiently late solutions
\[
 |A-\lambda q^\alpha|\le C A^\theta,\qquad q\in\mathbb Z_{>0}
\]
for any fixed \(C>0\); exponents \(\alpha\) need not be integers. More generally one may replace \(1/\alpha\) in the threshold by \(\sigma/\alpha\) when \(\log\operatorname{rad}q\le\sigma\log q+o(V)\), and use \(\alpha>0\) when the exact equality \((b x)^d=(aR)^d q^s\) is ruled out, with \(\lambda=a/b\). For example, when \(R=p^2\) is an actual exterior square owner and \(p\nmid b\), exact equality is impossible for every \(\alpha>0\). The nonnegative \(\theta\) range is the meaningful one in the general quantitative estimate below; a negative \(\theta\) in the stated \(\alpha>1\) setting follows by comparison with \(\theta=0\).

The rational input is [AbcInequalityRationals](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/statements/AbcInequalityRationals.lean), independently checked [by Sutherland, row 2](https://math.mit.edu/~drew/alpoge-anon-claude/). The structure is related to the existing [radical-distance bound for integer and rational approximants](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/factorial-mixed-degree-cofactor-profiles.md), but rounding \(q^{s/d}\) to an integer may give an approximant of full radical. Clearing the fractional exponent before applying abc is the new point.

## 1. Power-lift estimate, with actual effective constants

Applying checked abc to \(x+c\) shows \(\log\operatorname{rad}(x+c)=(1-o(1))V\), since the primes of \(x\) have log radical \(O(n)\). As \(\operatorname{rad}(x+c)\le(x+c)\operatorname{rad}R/R\le(x+c)/\sqrt R\), uniformly \(\log R=o(V)\) and \(\log A\sim V\).

Allow \(a,b,q,s,d\) positive integers to vary, with \(d=o(x)\). Let \(M=(a/b)q^{s/d}\), \(e=\max(1,|A-M|)\), \(X=(b x)^d\), \(Y=(aR)^d q^s\), \(D=X-Y\), and assume \(D\ne0\). For any checked exponent/constant pair \((\eta,K)\) in the formulation \(z\le K\,\operatorname{rad}(xyz)^{1+\eta}\) on coprime positive triples, one has
\[
 \log e+\log\operatorname{rad}(abRq)
 \ \ge\ \log A-\frac{\eta}{1+\eta}\,d(V+\log b)
 -\frac{\log K}{1+\eta}-O_c(n+\log(2d)).                        \tag{1}
\]
If \(e>A/(4d)\), the inequality follows from \(\log e>\log A-\log(4d)\), enlarging the fixed error constant if needed. Otherwise \(|RM-x|\le Re+|c|\), and \(d(e/A+|c|/x)\) stays bounded. The mean value theorem yields
\[
 |D|\ll_c d\,(b x)^d\, e/A.
\]
Writing \(g=\gcd(X,Y)\), the reduced signed triple has largest term at least \(X/g\), and its radical is at most \(\operatorname{rad}(x)\operatorname{rad}(abRq)|D|/g\). Rearrange abc; the \(+\eta\log g\) surplus in the radical lower bound is nonnegative and can be dropped. Substitute the displayed estimate for \(D\) to get (1). In the opening fixed-\(\alpha>1\) assertion, write \(\alpha=s/d\) in lowest terms. Choose a prime \(\ell\in(n/2,n]\) outside the fixed support of \(abc\); at such an \(\ell\), \(v_\ell(x)=1\), \(v_\ell(R)=0\) since \(R\mid x+c\), and equality \(X=Y\) would force \(d\equiv0\bmod s\), impossible. With \(\log\operatorname{rad}q\le (\sigma/\alpha)\log A+o(V)\) when \(M\sim A\), (1) at small fixed \(\eta\) proves the strict-margin claims.

For clarity, the exact formal rational constant at \(\eta=1/(j+1)\) is \(K=T_3(12j+90)\), \(T_0(t)=t\), \(T_{i+1}(t)=2^{T_i(t)}\). Choose
\[
 j=\left\lfloor\frac{\log_2(\log_2(\sqrt n/\log 2))-90}{12}\right\rfloor .
\]
For large \(n\), this is nonnegative, \(\log K\le\sqrt n\), and \(j=(\log\log n)/(12\log2)+O(1)\). Write \(K_0=12\log 2\). Then the leading effective loss in (1) is
\[
 (K_0+o(1))\frac{d(V+\log b)}{\log\log n}.
\]
In particular, let \(0\le\theta\le1\), \(0\le\sigma\le1\), allow \(\alpha=s/d>0\) to vary, and fix \(\rho_0,\delta>0\) with \(1-\theta-\sigma/\alpha\ge\rho_0\) and
\(d\le(\rho_0/K_0-\delta)\log\log n\). Assume \(\log(ab)=o(V)\), \(\log\operatorname{rad}q\le\sigma\log q+o(V)\), and \(D\ne0\) as above. Then (1) rules out \(|A-M|\le A^{\theta+o(1)}\), uniformly along the data. The bounded ratio \(\sigma/\alpha\le1-\rho_0\) guarantees that substituting \(\log q=(\log A-\log(a/b)+o(1))/\alpha\) loses only \(o(V)\), even when \(\alpha\) moves.

## 2. Fixed real algebraic scaling

Let instead \(\lambda>0\) be a fixed real algebraic number and \(E=\mathbb Q(\lambda^d)\), \(D_0=[E:\mathbb Q]\), with \(s,d\) fixed. The analogous strict-margin exclusion holds whenever
\[
                      (1-\theta)/D_0>\sigma/\alpha ,
\]
again assuming the exact power comparison is not zero. For example \(\lambda=1+\sqrt2\), \(\alpha=5/2\), unrestricted \(q\), and any fixed \(\theta<1/5\) are permitted.

Indeed compare \(X=kx^d\), \(Y=k\lambda^dR^dq^s\) after a fixed denominator-clearing \(k\), and \(D=X-Y\). Their normalized projective height is at least \(dV-G-O(1)\) where \(G\) is the normalized log norm of their common integral ideal gcd. The normalized log norm of \(D\) is at most \(dV-(1-\theta)V/D_0+o(V)\): the chosen embedding saves \((1-\theta)V\) and all others are \(O(\exp(dV+o(V)))\). The normalized log support of the reduced triple is bounded by \(\log\operatorname{rad}(Rq)+O(n)+(\log|\operatorname{Norm}D|)/D_0-G\); \(k,\lambda\) contribute fixed support. Thus fixed-field three-term abc, e.g. verified [SharpHigherABC with \(n=2\)](https://github.com/openai/math/blob/main/lean/ComparatorChallenges/SharpHigherABC.lean), with the same fixed field as base and extension, gives the contradiction. If \(\lambda^d\notin\mathbb Q\) then \(D\ne0\) automatically. If it is rational and \(\alpha>1\), the same prime \(\ell\in(n/2,n]\) can avoid its fixed support.


## 3. Several algebraic power terms with strict logarithmic profiles

Fix \(k\ge2\) and rationals \(\alpha_i=s_i/d_i>0\). Suppose along a sequence of actual cofactors there are positive integers \(q_i\), positive real numbers \(t_i=q_i^{\alpha_i}\), and fixed logarithmic rates
\[
 \log t_i=(\beta_i+o(1))\log A,\qquad
 1=\beta_1>\beta_2>\cdots>\beta_k>0,\qquad
 \log\operatorname{rad}q_i\le\sigma_i\log q_i+o(V)
\]
with fixed \(0\le\sigma_i\le1\). Define the actual residual \(Z=x-R\sum_i t_i\), suppose it is nonzero, and assume \(\log|Z|=(\gamma+o(1))V\) for a fixed real \(\gamma<1\). Let \(\beta_j'=\max(\beta_j,\gamma)\) for \(1\le j\le k\), \(\beta_{k+1}'=\gamma\), and
\[
 S_*=\sum_{j=1}^k
 \frac{\beta_j'-\beta'_{j+1}}{d_1\cdots d_j},
 \qquad
 T_*=\sum_{i=1}^k\frac{\sigma_i\beta_i}{\alpha_i}.
\]
No such sequence exists if \(2T_*<S_*\) and the real numbers \(1-\gamma,\beta_2-\gamma,\ldots,\beta_k-\gamma\) are linearly independent over \(\mathbb Q\). One may replace each denominator \(d_1\cdots d_j\) in \(S_*\) by any uniform upper bound on \([\mathbb Q(t_1,\ldots,t_j):\mathbb Q]\).

For example, choose \(k=2\), \(\alpha_1=41/2,\alpha_2=91/3\), \(\beta_2=\sqrt2/2\), unrestricted radicals \(\sigma_1=\sigma_2=1\), and residual \(\gamma=0\). Then \(S_*=(1-\beta_2)/2+\beta_2/6>0.26\), while \(2T_*<0.145\). Thus such actual cofactors cannot be approximated by those two fractional powers with the stated exponents and logarithmically bounded residual, e.g. when \(|Z|\) is bounded above and away from zero. This is an example of a shape restriction, not a squarefree theorem.

To prove the assertion, use \(E=\mathbb Q(t_1,\ldots,t_k)\) of bounded degree. Each \(t_i\) is integral; \(E\) is unramified outside primes dividing \(\prod d_iq_i\) by the monic defining polynomials. The relative ramification charge over \(\mathbb Q\) is at most \(\sum_i\log\operatorname{rad}q_i+O(1)\): at each rational prime \(\ell\), the normalized charge has coefficient \(\sum_{\mathfrak p\mid\ell}(e_{\mathfrak p}-1)f_{\mathfrak p}/[E:\mathbb Q]\le1\). Apply [checked SharpHigherABC](https://math.mit.edu/~drew/abc/#sharphigherabc), over base \(\mathbb Q\), to the nonzero coordinates \((x,-Rt_1,\ldots,-Rt_k,-Z)\), whose sum is zero, with \(Z\) as the last coordinate. The relative ratio field degree is at most \(\prod d_i\). Let \(G\) denote the normalized log norm of their ideal gcd. The height is at least \(V-G\), and the radical is at most
\[
 O(n)+\log R+\sum_i\log\operatorname{rad}q_i
       +\frac{\log|\operatorname{Norm}_{E/\mathbb Q}Z|}{[E:\mathbb Q]}-G .
\]
Every embedding preserves \(|t_i|\). Among all embeddings of \(E\), a proportion \(1/[\mathbb Q(t_1,\ldots,t_j):\mathbb Q]\) fixes the first \(j\) terms. For those embeddings,
\[
 |Z^\tau|=\big|Z+R\sum_{i>j}(t_i-t_i^\tau)\big|
       \le \exp((\beta_{j+1}'+o(1))V).
\]
For all embeddings the initial bound is \(\exp((1+o(1))V)\). These are nested subsets of embeddings, giving by telescoping
\(\log|\operatorname{Norm}Z|/[E:\mathbb Q]\le (1-S_*+o(1))V\).
Also \(\sum\log\operatorname{rad}q_i\le(T_*+o(1))V\), and \(\log R=o(V)\) as before. Hence radical plus charge is at most \((1-S_*+2T_*+o(1))V-G\). The gcd contribution cancels against the height with favorable surplus, giving a contradiction at small fixed abc epsilon outside a fixed homogeneous exceptional polynomial.

The polynomial must indeed be nonzero on the tuple for large \(n\): its variables omit \(Z\), but by the invertible homogeneous linear change replacing \(Rt_1\) by \(x-\sum_{i\ge2}Rt_i-Z\), it becomes a nonzero homogeneous polynomial \(P(x,Rt_2,\ldots,Rt_k,Z)\). Subtract \(\gamma\) from each coordinate weight, which does not change pairwise monomial orders due to homogeneity. The independence assumption makes distinct monomial weights distinct: if the exponents on all coordinates other than \(Z\) agree, homogeneity already forces the \(Z\) exponent to agree. The unique leading monomial dominates at the chosen real embedding, so no vanishing occurs. In particular if \(\{1,\beta_2,\ldots,\beta_k\}\) is independent, every rational \(\gamma<1\), including 0, meets the independence hypothesis. More generally for fixed independent \(\{1,\beta_2,\ldots,\beta_k\}\) and fixed abc margin, vanishing could only occur for finitely many \(\gamma\), arising by equating two distinct monomial weights of the exceptional polynomial. This is a finite-exception reduction, not a claim excluding those exceptional rates.

If the positive sum \(\sum_i t_i\) is *exactly* rational, each \(t_i\) is rational: every embedding preserves the absolute values of each summand and the positive real sum, so triangle equality forces every conjugate summand to equal the original positive summand. Thus all terms are integral powers in the exact rational case (in reduced exponent notation), and exact sums are not a novel case of this argument; compare the [full summands result](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/factorial-many-full-summands-vojta.md). This section concerns approximate, possibly genuinely algebraic sums and their allowable profiles, not general square owners.


A direct rounding case of §3 needs no separate assumption on the residual exponent. For \(c>0\), if \(A=\lfloor\sum_i t_i\rfloor\), then \(Z=-c-R(\sum_i t_i-A)\), so \(1\le |Z|\le |c|+R\). For \(c<0\) use \(A=\lceil\sum_i t_i\rceil\) and get the same bound with the opposite sign. Hence \(\gamma=0\) automatically, and the generic-weight criterion applies. Conversely ordinary greedy rounding to separate power grids typically only saves the reciprocal power exponents in the residual scale; those savings do not in general exceed the radical and ramification costs here. The inequalities therefore constrain unusually close mixed-power profiles, not arbitrary cofactors.
